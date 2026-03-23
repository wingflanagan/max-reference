<%Option Explicit%>
<html>
<head><title>Lung Post-Tx PFT Update</title></head>
<body bgcolor=white style="font:10pt Arial">
<!--#INCLUDE VIRTUAL="/vbs/common/validateDate.js"-->
<%
Dim conn_max,conn_mindu,conn_mindh,rs,MRN,mySql,sqlIns,sqlVal,testDate

Function sqlStr(str)
	sqlStr = Replace(Replace(str, "'", "''"), CHR(34), "&quot;")
End Function

Set conn_max = Server.CreateObject("ADODB.connection")
conn_max.open Session("conn_max")
Set conn_mindu = Server.CreateObject("ADODB.connection")
conn_mindu.open Session("conn_mind")
Set conn_mindh = Server.CreateObject("ADODB.connection")
conn_mindh.open Session("conn_mindh")

Set rs = conn_max.Execute("SELECT * FROM PatientDemographic WHERE PatientID = " & Request("ID"))
MRN = "U" & Replace(rs("HospitalNum"),"-","")
%>
<table width=635 border=0 cellpadding=0 cellspacing=0 style="font:11pt Arial;color:purple">
<tr><td><b><%=rs("LastName")%>, <%=rs("FirstName")%>&nbsp;<%=rs("MiddleName")%>&nbsp;&nbsp;<%=MRN%></td>
<td><b><%=rs("PatientType")%></td>
<td align=right><b>DOB <%=rs("DOB")%></td></tr>
<tr><td colspan=3><hr noshade size=1></td></tr>
</table>
<%
rs.Close
Set rs = Nothing

If Request("Action") = "Update" Then
  If Len(Request("TestID")) > 0 Then
    If Len(Request("TestDate")) > 0 Then
      testDate = Request("TestDate") & " " & Request("TestTime")
      If testDateExists(MRN,testDate) = "true" Then
        Response.Write("<p><font color=red><b>Test Date must not match internal lab test date.  Please change Datetime.")
        Response.End
      End If
      mySql = "UPDATE LungPostTxPFTs SET"
      mySql = mySql & " TestDate = '"& testDate & "'"
      mySql = mySql & ",Loc = '"& Request("Loc")&"'"
      mySql = mySql & ",FEV1FVC = '"& Request("FEV1FVC")&"'"
      mySql = mySql & ",FVC = '"& Request("FVC")&"'"
      mySql = mySql & ",FVCPercent = '"& Request("FVCPercent")&"'"
      mySql = mySql & ",FEV1 = '"& Request("FEV1")&"'"
      mySql = mySql & ",FEV1Percent = '"& Request("FEV1Percent")&"'"
      mySql = mySql & ",FEF = '"& Request("FEF")&"'"
      mySql = mySql & ",FEFPercent = '"& Request("FEFPercent")&"'"
      mySql = mySql & ",TLC = '"& Request("TLC")&"'"
      mySql = mySql & ",TLCPercent = '"& Request("TLCPercent")&"'"
      mySql = mySql & ",RV = '"& Request("RV")&"'"
      mySql = mySql & ",RVPercent = '"& Request("RVPercent")&"'"
      mySql = mySql & ",DLCO = '"& Request("DLCO")&"'"
      mySql = mySql & ",DLCOPercent = '"& Request("DLCOPercent")&"'"
      mySql = mySql & " WHERE TestID = " & Request("TestID")
	Else
	  mySql = "DELETE FROM LungPostTxPFTs WHERE TestID = " & Request("TestID")
	End If
	conn_max.Execute(mySql)
  ElseIf Len(Request("TestDate")) > 0 Then
    testDate = Request("TestDate") & " " & Request("TestTime")
    If testDateExists(MRN,testDate) = "true" Then
      Response.Write("<p><font color=red><b>Test Date must not match internal lab test date.  Please change Datetime.")
      Response.End
    End If
	sqlIns = "INSERT INTO LungPostTxPFTs (PatientID, TestDate"
	sqlVal = "VALUES (" & Request("ID") & ",'" & testDate & "'"

	sqlIns = sqlIns & ",Loc"
	sqlVal = sqlVal &",'" & Request("Loc")&"'"

	sqlIns = sqlIns & ",FEV1FVC"
	sqlVal = sqlVal &",'" & Request("FEV1FVC")&"'"

	sqlIns = sqlIns & ",FVC"
	sqlVal = sqlVal &",'" & Request("FVC")&"'"
	sqlIns = sqlIns & ",FVCPercent"
	sqlVal = sqlVal &",'" & Request("FVCPercent")&"'"

	sqlIns = sqlIns & ",FEV1"
	sqlVal = sqlVal &",'" & Request("FEV1")&"'"
	sqlIns = sqlIns & ",FEV1Percent"
	sqlVal = sqlVal &",'" & Request("FEV1Percent")&"'"

	sqlIns = sqlIns & ",FEF"
	sqlVal = sqlVal &",'" & Request("FEF")&"'"
	sqlIns = sqlIns & ",FEFPercent"
	sqlVal = sqlVal &",'" & Request("FEFPercent")&"'"

	sqlIns = sqlIns & ",TLC"
	sqlVal = sqlVal &",'" & Request("TLC")&"'"
	sqlIns = sqlIns & ",TLCPercent"
	sqlVal = sqlVal &",'" & Request("TLCPercent")&"'"

	sqlIns = sqlIns & ",RV"
	sqlVal = sqlVal &",'" & Request("RV")&"'"
	sqlIns = sqlIns & ",RVPercent"
	sqlVal = sqlVal &",'" & Request("RVPercent")&"'"

	sqlIns = sqlIns & ",DLCO"
	sqlVal = sqlVal &",'" & Request("DLCO")&"'"
	sqlIns = sqlIns & ",DLCOPercent)"
	sqlVal = sqlVal &",'" & Request("DLCOPercent")&"')"

	conn_max.Execute(sqlIns & sqlVal)
  End If
  Response.Redirect("PFTs.asp?ID=" & Request("ID"))
End If
%>
<b>Lung Post-Tx Pulmonary Function Test</b></p>
<form action="PFTsUpd.asp?Action=Update&ID=<%=Request("ID")%>&TestID=<%=Request("TestID")%>" method=post>
<table border=1 cellpadding=2 cellspacing=0 style="font:8pt Arial">
<tr bgcolor=lightyellow><td align=center><b>Date</td>
<td align=center><b>Time</td>
<td align=center><b>Location</td>
<td align=center><b>FEV1/FVC</td>
<td align=center colspan=2><b>FVC</td>
<td align=center colspan=2><b>FEV1</td>
<td align=center colspan=2><b>FEF25-75%</td>
<td align=center colspan=2><b>TLC</td>
<td align=center colspan=2><b>RV</td>
<td align=center colspan=2><b>DLCO</td>
</tr>
<%If Len(Request("TestID")) = 0 Then%>
	<tr><td align=center><input type=text name=TestDate onBlur="validate_date(this,'Study Date')" maxlength=10 size=9 style="font:8pt Arial"></td>
	<td align=center><input type=text name=TestTime maxlength=11 size=8 style="font:8pt Arial"></td>
	<td><input type=radio name=Loc value=UWMC>UWMC <input type=radio name=Loc value=External>External</td>
	<td align=center><input type=text name=FEV1FVC maxlength=10 size=3 style="font:8pt Arial" onkeyup="this.value=this.value.replace(/[^0-9\.]/g,'')"></td>
	<td><input type=text name=FVC maxlength=10 size=3 style="font:8pt Arial" onkeyup="this.value=this.value.replace(/[^0-9\.]/g,'')"></td>
	<td><input type=text name=FVCPercent maxlength=10 size=1 style="font:8pt Arial" onkeyup="this.value=this.value.replace(/[^0-9\.]/g,'')">%</td>
	<td><input type=text name=FEV1 maxlength=10 size=3 style="font:8pt Arial" onkeyup="this.value=this.value.replace(/[^0-9\.]/g,'')"></td>
	<td><input type=text name=FEV1Percent maxlength=10 size=1 style="font:8pt Arial" onkeyup="this.value=this.value.replace(/[^0-9\.]/g,'')">%</td>
	<td><input type=text name=FEF maxlength=10 size=3 style="font:8pt Arial" onkeyup="this.value=this.value.replace(/[^0-9\.]/g,'')"></td>
	<td><input type=text name=FEFPercent maxlength=10 size=1 style="font:8pt Arial" onkeyup="this.value=this.value.replace(/[^0-9\.]/g,'')">%</td>
	<td><input type=text name=TLC maxlength=10 size=3 style="font:8pt Arial" onkeyup="this.value=this.value.replace(/[^0-9\.]/g,'')"></td>
	<td><input type=text name=TLCPercent maxlength=10 size=1 style="font:8pt Arial" onkeyup="this.value=this.value.replace(/[^0-9\.]/g,'')">%</td>
	<td><input type=text name=RV maxlength=10 size=3 style="font:8pt Arial" onkeyup="this.value=this.value.replace(/[^0-9\.]/g,'')"></td>
	<td><input type=text name=RVPercent maxlength=10 size=1 style="font:8pt Arial" onkeyup="this.value=this.value.replace(/[^0-9\.]/g,'')">%</td>
	<td><input type=text name=DLCO maxlength=10 size=3 style="font:8pt Arial" onkeyup="this.value=this.value.replace(/[^0-9\.]/g,'')"></td>
	<td><input type=text name=DLCOPercent maxlength=10 size=1 style="font:8pt Arial" onkeyup="this.value=this.value.replace(/[^0-9\.]/g,'')">%</td>
	</tr>
<%Else
	Set rs = conn_max.Execute("SELECT * FROM LungPostTxPFTs WHERE PatientID = " & Request("ID") & " AND TestID = " & Request("TestID"))
	If Not rs.EOF Then%>
		<tr><td align=center><input type=text name="TestDate" onBlur="validate_date(this,'Study Date')" maxlength=10 size=9 value="<%=trimTime(rs("TestDate"))%>" style="font:8pt Arial"></td>
		<td align=center><input type=text name=TestTime maxlength=11 size=8 value="<%=getTime(rs("TestDate"))%>" style="font:8pt Arial"></td>
		<td><input type=radio name=Loc value=UWMC <%If rs("Loc") = "UWMC" Then Response.Write "checked"%>>UWMC
		<input type=radio name=Loc value=External <%If rs("Loc") = "External" Then Response.Write "checked"%>>External</td>
		<td align=center><input type=text name="FEV1FVC" maxlength=10 size=3 value="<%=rs("FEV1FVC")%>" style="font:8pt Arial" onkeyup="this.value=this.value.replace(/[^0-9\.]/g,'')"></td>
		<td><input type=text name="FVC" maxlength=10 size=3 value="<%=rs("FVC")%>" style="font:8pt Arial" onkeyup="this.value=this.value.replace(/[^0-9\.]/g,'')"></td>
		<td><input type=text name="FVCPercent" maxlength=10 size=1 value="<%=rs("FVCPercent")%>" style="font:8pt Arial" onkeyup="this.value=this.value.replace(/[^0-9\.]/g,'')">%</td>
		<td><input type=text name="FEV1" maxlength=10 size=3 value="<%=rs("FEV1")%>" style="font:8pt Arial" onkeyup="this.value=this.value.replace(/[^0-9\.]/g,'')"></td>
		<td><input type=text name="FEV1Percent" maxlength=10 size=1 value="<%=rs("FEV1Percent")%>" style="font:8pt Arial" onkeyup="this.value=this.value.replace(/[^0-9\.]/g,'')">%</td>
		<td><input type=text name="FEF" maxlength=10 size=3 value="<%=rs("FEF")%>" style="font:8pt Arial" onkeyup="this.value=this.value.replace(/[^0-9\.]/g,'')"></td>
		<td><input type=text name="FEFPercent" maxlength=10 size=1 value="<%=rs("FEFPercent")%>" style="font:8pt Arial" onkeyup="this.value=this.value.replace(/[^0-9\.]/g,'')">%</td>
		<td><input type=text name="TLC" maxlength=10 size=3 value="<%=rs("TLC")%>" style="font:8pt Arial" onkeyup="this.value=this.value.replace(/[^0-9\.]/g,'')"></td>
		<td><input type=text name="TLCPercent" maxlength=10 size=1 value="<%=rs("TLCPercent")%>" style="font:8pt Arial" onkeyup="this.value=this.value.replace(/[^0-9\.]/g,'')">%</td>
		<td><input type=text name="RV" maxlength=10 size=3 value="<%=rs("RV")%>" style="font:8pt Arial" onkeyup="this.value=this.value.replace(/[^0-9\.]/g,'')"></td>
		<td><input type=text name="RVPercent" maxlength=10 size=1 value="<%=rs("RVPercent")%>" style="font:8pt Arial" onkeyup="this.value=this.value.replace(/[^0-9\.]/g,'')">%</td>
		<td><input type=text name="DLCO" maxlength=10 size=3 value="<%=rs("DLCO")%>" style="font:8pt Arial" onkeyup="this.value=this.value.replace(/[^0-9\.]/g,'')"></td>
		<td><input type=text name="DLCOPercent" maxlength=10 size=1 value="<%=rs("DLCOPercent")%>" style="font:8pt Arial" onkeyup="this.value=this.value.replace(/[^0-9\.]/g,'')">%</td>
		</tr>
	<%End If
	rs.Close
	Set rs = Nothing
End If
conn_max.Close
Set conn_max = Nothing
%>
</table>
<p><input type=submit name=btnSubmit value=Save></p>
</form>
</body>
</html>
<%
Function testDateExists(MRN,testDate)
    mySql = "SELECT l.collect_dttm" & _
    " FROM pat_id i1,pat_id i2,vw_lab_batt_result_mcode l" & _
    " WHERE i1.id = '" & MRN & "'" & _
    " AND i1.ent_id = i2.ent_id" & _
    " AND i2.id = l.pat_no" & _
    " AND l.collect_dttm = '" & testDate & "'" & _
    " AND l.result_status in ('F','P')"
    Set rs = conn_mindu.Execute(mySql)
    If rs.EOF Then
	    rs.Close
	    Set rs = Nothing
        Set rs = conn_mindh.Execute(mySql)
        If Not rs.EOF Then testDateExists = "true"
    Else
        testDateExists = "true"
    End If
	rs.Close
	Set rs = Nothing
End Function

Function trimTime(dt)
	If InStr(dt," ") > 0 Then
		trimTime = Mid(dt,1,InStr(dt," "))
	Else
		trimTime = dt
	End If
End Function

Function getTime(dt)
	If InStr(dt," ") > 0 Then
		getTime = Mid(dt,InStr(dt," ")+1,Len(dt))
	Else
		getTime = ""
	End If
End Function
%>