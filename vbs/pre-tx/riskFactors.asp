<%Option Explicit%>
<!!!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0//EN" "http://www.w3.org/TR/REC-html40/strict.dtd">
<html>

	<head>
		<meta http-equiv="content-type" content="text/html;charset=iso-8859-1">
		<meta name="generator" content="Adobe GoLive 4">
		<title>MAX Database</title>
		<link href="../stylesheets/enb.css" rel="styleSheet" type="text/css">
		
<SCRIPT LANGUAGE="JavaScript">
// The following functions were written by Tom Wittbrodt
// Copyright (c) 1998, 1999 Tom Wittbrodt
// License is granted if and only if this entire
// copyright notice is included.
function validate_date(date_field, desc) {
        if (!date_field.value)
                return true;
        var in_date = stripCharString(date_field.value," ");
        in_date = in_date.toUpperCase();
        var date_is_bad = 0;
        if (!allowInString(in_date,"/0123456789T+-"))
                date_is_bad = 1; // invalid characters in date
        if (!date_is_bad) {
                var has_rdi = 0;
                if (in_date.indexOf("T") >= 0){
                        has_rdi = 1;
                }
                if (!date_is_bad && has_rdi && (in_date.indexOf("T") != 0)) {
                        date_is_bad = 2; // relative date index character is not in first position
                }
                if (!date_is_bad && has_rdi && (in_date.length == 1)) {
                        var d = new Date();
						var return_month = parseInt(d.getMonth() + 1).toString();
						return_month = (return_month.length==1 ? "0" : "") + return_month;
						var return_date =  parseInt(d.getDate()).toString();
						return_date = (return_date.length==1 ? "0" : "") + return_date;
				        in_date = return_month + "/" + return_date + "/" + get_full_year(d);
                        has_rdi = 0; // date doesn't have rdi char anymore (will also cause failure of add'l rdi checks, which is a good thing)
                }
                if (!date_is_bad && has_rdi && (in_date.length > 1) && !(in_date.charAt(1) == "+" || in_date.charAt(1) == "-")) {
                        date_is_bad = 3; // length of rdi string is greater than 1 but second char is not "+" or "-"
                }
                if (!date_is_bad && has_rdi && isNaN(parseInt(in_date.substring(2,in_date.length),10))) {
                        date_is_bad = 4; // rdi value is not a number
                }
                if (!date_is_bad && has_rdi && (parseInt(in_date.substring(2,in_date.length),10) < 0)) {
                        date_is_bad = 5; // rdi value is not a positive integer
                }
                if (!date_is_bad && has_rdi) {
                        var d = new Date();
                        ms = d.getTime();
                        offset = parseInt(in_date.substring(2,in_date.length),10);
                        if(in_date.charAt(1) == "+") {
                                ms += (86400000 * offset);
                        } else {
                                ms -= (86400000 * offset);
                        }
                        d.setTime(ms);
						var return_month = parseInt(d.getMonth() + 1).toString();
						return_month = (return_month.length==1 ? "0" : "") + return_month;
						var return_date =  parseInt(d.getDate()).toString();
						return_date = (return_date.length==1 ? "0" : "") + return_date;
				        in_date = return_month + "/" + return_date + "/" + get_full_year(d);
                        has_rdi = 0;
                }
        }
        if (!date_is_bad) {
                var date_pieces = new Array();
                date_pieces = in_date.split("/");
                if (date_pieces.length == 2) {
                        var d = new Date();
                        in_date = in_date + "/" + get_full_year(d);
                        date_pieces = in_date.split("/");
                }
                if (date_pieces.length != 3 || parseInt(date_pieces[0],10) < 1 || parseInt(date_pieces[0],10) > 12
                                || parseInt(date_pieces[1],10) < 1 || parseInt(date_pieces[1],10) > 31
                                || (date_pieces[2].length != 2 && date_pieces[2].length != 4)) {
                        date_is_bad = 6;  // date is not in format of m[m]/d[d]/yy[yy]
                }
        }
        if (date_is_bad) {
                alert(desc + " must be in the format of mm/dd/yy, mm/dd/yyyy, t, t+n or t-n.");
                date_field.focus();
                return (false);
        }

        var ms = Date.parse(in_date);
        var d = new Date();
        d.setTime(ms);
		var return_date = d.toLocaleString();
		var return_month = parseInt(d.getMonth() + 1).toString();
		return_month = (return_month.length==1 ? "0" : "") + return_month;
		var return_date =  parseInt(d.getDate()).toString();
		return_date = (return_date.length==1 ? "0" : "") + return_date;
        return_date = return_month + "/" + return_date + "/" + get_full_year(d);
        date_field.value = return_date;
        return true;
}       // normalize the year to yyyy
function get_full_year(d) {
		var y = ""
		if (d.getFullYear() != null)
		{
			y = d.getFullYear();
			if (y < 1970) y+= 100;
		} else
		{
	        y = d.getYear();
	        if (y > 69  && y < 100) y += 1900;
	        if (y < 1000) y += 2000;
		}
        return y;
}
// The following functions were written by Gordon McComb
// More information can be found here: http://www.javaworld.com/javaworld/jw-02-1997/jw-02-javascript.html
function stripCharString (InString, CharString)  {
        var OutString="";
   for (var Count=0; Count < InString.length; Count++)  {
        var TempChar=InString.substring (Count, Count+1);
      var Strip = false;
      for (var Countx = 0; Countx < CharString.length; Countx++) {
        var StripThis = CharString.substring(Countx, Countx+1)
         if (TempChar == StripThis) {
                Strip = true;
            break;
         }
      }
      if (!Strip)
        OutString=OutString+TempChar;
   }
        return (OutString);
}
function allowInString (InString, RefString)  {
        if(InString.length==0) return (false);
        for (var Count=0; Count < InString.length; Count++)  {
        var TempChar= InString.substring (Count, Count+1);
      if (RefString.indexOf (TempChar, 0)==-1)
        return (false);
   }
   return (true);
}

</SCRIPT>		
		
	</head>

	<body bgcolor=white>
		<table border="0" cellpadding="0" cellspacing="0">
			

					<%
					'Declare variables needed
					Dim strInsert
					Dim objRS
					Dim objRS1
					Dim objRS2
					Dim objRS3
					Dim objRS4
					Dim objRSmax
					Dim objCmd
					Dim allFeet
					Dim objCmd1
					Dim objCmd2
					Dim objCmd3
					Dim objCmd4
					Dim PercentValue
					Dim oConn
					Dim strValues
					Dim strSQL
					Dim strSQL1
					Dim objParm
					Dim objParm1
					Dim objParm2
					Dim adCmdText
					Dim blnCriticalError
					Dim blnFirstParameter
					Dim adCmdStoredProc
					Dim adInteger
					Dim adParamInput
					Function newstr(str)
					newstr = Replace(Replace(str, "'", "''"), CHR(34), "&quot;")
					End Function
					Dim objRSNut


					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1


					Set objCmd2 = Server.CreateObject("ADODB.command")
					Set objParm2 = Server.CreateObject("ADODB.Parameter")
					Set objRS2 = Server.CreateObject("ADODB.recordset")

					Set objCmd2.ActiveConnection = oConn
					objCmd2.CommandText = "qpagePatientInfoReferral"
					objCmd2.CommandType = adCmdStoredProc

					objParm2.Name = "IDReferral"
					objParm2.Type = adInteger
					objParm2.Direction = adParamInput
					objParm2.Value = Request.QueryString("Referral")
					objCmd2.Parameters.Append objParm2

					Set objRS2 = objCmd2.Execute
					%>
				<tr>
				
				<td valign="top" width="597">

					<p>
					<table border="0" cellpadding="0" cellspacing="0" width="100%" bgcolor="#dbdbdb" >
						<tr align="right">
						<td align="left" width="45%">
							<Font color="#191995"  size=3>
								<b><%=objRS2("LastName")%>, <%=objRS2("FirstName")%></b></Font></td>
							<td align="left" width="15%">
							<Font color="#191995"  size=3>
								<b><%=objRS2("PatientType")%></b></Font></td>
							<td align="right" width="40%">
							<Font color="#191995"  size=3>
								<b>U<%=objRS2("HospitalNum")%>  DOB: <%=objRS2("DOB")%></b></Font></td>
							</tr>
					</table>
					<hr>
				<%'Verify user access rights
					Dim UserRS
					Dim FullAccess
					Set UserRS=Server.CreateObject("ADODB.recordset")
					Set UserRS = oConn.Execute("SELECT * FROM Users WHERE UserLogin = '" &Session("user_id")& "'")

					FullAccess= UserRS("FullAccess")
					

' *******************************************************************************************************
' * Step1: Display the Lab data of a selected Liver Recipient from scroll bar
' *******************************************************************************************************
			If not objRS2("PatientType")="Donor" and objRS2("Organ")="Liver" Then

			If Request.Form("Action") = "Update" Then

					'Set required variables
					adCmdText = 1

					'Start building the SQL string to update insurance table
					strSQL = "UPDATE PreTxClinical SET "

					'Add the value to the SQL string
					strSQL = strSQL & " LastChange = '"& Cstr(Date) & "' "

					strSQL = strSQL & ", MedCondition = '"& Cstr(Request.Form("txtMedCondition")) & "'"
					strSQL = strSQL & ", LifeSupport = '"& Cstr(Request.Form("txtLifeSupport")) & "'"
					strSQL = strSQL & ", OnVentilator = '"& Cstr(Request.Form("txtOnVentilator")) & "'"
					strSQL = strSQL & ", ArtificialLiver = '"& Cstr(Request.Form("txtArtificialLiver")) & "'"
					strSQL = strSQL & ", OtherMechanism = '"& Cstr(newstr(Request.Form("txtOtherMechanism"))) & "'"
					strSQL = strSQL & ", PhyCapacity = '"& Cstr(Request.Form("txtPhyCapacity")) & "'"
					strSQL = strSQL & ", OtherFactors = '"& Cstr(newstr(Request.Form("txtOtherFactors"))) & "'"
					strSQL = strSQL & ", WeightRange= '"& Cstr(Request.Form("txtWeightRange")) & "'"
					
					If Len(Request.Form("txtCmHeight"))=0 Then
						strSQL = strSQL & ", inHeight = Null"
						strSQL = strSQL & ", ftHeight = Null"
						strSQL = strSQL & ", cmHeight = Null"
					Else
						strSQL = strSQL & ", cmHeight = "& CDbl(Request.Form("txtCmHeight"))
						strSQL = strSQL & ", ftHeight = " &CInt(Fix(Request.Form("txtCmHeight") / 30.48))
						strSQL = strSQL & ", inHeight = " &CInt(((Request.Form("txtCmHeight") /30.48)-Fix(Request.Form("txtCmHeight") / 30.48))*12)

					End If
					If Len(Request.Form("txtKgWeight"))=0 Then
						strSQL = strSQL & ", lbsWeight = Null"
						strSQL = strSQL & ", kgWeight = Null"
						strSQL = strSQL & ", BMI = Null"
					Else
						strSQL = strSQL & ", kgWeight = "& CDbl(Request.Form("txtKgWeight"))
						strSQL = strSQL & ", lbsWeight = " &CInt(Request.Form("txtKgWeight")*2.20462262185)
						If Len(Request.Form("txtCmHeight"))=0 Then
						strSQL = strSQL & ", BMI = Null"
						Else
							strSQL = strSQL & ", BMI = " &CDbl(Request.Form("txtKgWeight")/Request.Form("txtCmHeight")/Request.Form("txtCmHeight")*10000)
						End If
					End If
					strSQL = strSQL & ", FamilyHeartPb = '" &Cstr(Request.Form("txtFamilyHeartPb")) & "'"
					strSQL = strSQL & ", FamilyHeartPbDetail = '" &Cstr(Request.Form("txtFamilyHeartPbDetail")) & "'"
					strSQL = strSQL & ", FamilyAllergy = '" &Cstr(Request.Form("txtFamilyAllergy")) & "'"
					strSQL = strSQL & ", FamilyAllergyDetail = '" &Cstr(Request.Form("txtFamilyAllergyDetail")) & "'"
					strSQL = strSQL & ", FamilyDiabetes = '" &Cstr(Request.Form("txtFamilyDiabetes")) & "'"
					strSQL = strSQL & ", FamilyDiabetesDetail = '" &Cstr(Request.Form("txtFamilyDiabetesDetail")) & "'"
					strSQL = strSQL & ", FamilyCancer = '" &Cstr(Request.Form("txtFamilyCancer")) & "'"
					strSQL = strSQL & ", FamilyCancerDetail = '" &Cstr(Request.Form("txtFamilyCancerDetail")) & "'"
					strSQL = strSQL & ", FamilyBleeding = '" &Cstr(Request.Form("txtFamilyBleeding")) & "'"
					strSQL = strSQL & ", FamilyBleedingDetail = '" &Cstr(Request.Form("txtFamilyBleedingDetail")) & "'"
					strSQL = strSQL & ", FamilyNeurological = '" &Cstr(Request.Form("txtFamilyNeurological")) & "'"
					strSQL = strSQL & ", FamilyNeurologicalDetail = '" &Cstr(Request.Form("txtFamilyNeurologicalDetail")) & "'"
					strSQL = strSQL & ", FamilyAnesthesiaPb = '" &Cstr(Request.Form("txtFamilyAnesthesiaPb")) & "'"
					strSQL = strSQL & ", FamilyAnesthesiaPbDetail = '" &Cstr(Request.Form("txtFamilyAnesthesiaPbDetail")) & "'"
					strSQL = strSQL & ", FamilyLiverDz = '" &Cstr(Request.Form("txtFamilyLiverDz")) & "'"
					strSQL = strSQL & ", FamilyLiverDzDetail = '" &Cstr(Request.Form("txtFamilyLiverDzDetail")) & "'"
					strSQL = strSQL & ", FamilyRenalDz = '" &Cstr(Request.Form("txtFamilyRenalDz")) & "'"
					strSQL = strSQL & ", FamilyRenalDzDetail = '" &Cstr(Request.Form("txtFamilyRenalDzDetail")) & "'"
					If Request.Form("txtFamilyHx") = "1" then
					strSQL = strSQL & ", FamilyHx = 'Unknown'"
					Else
					strSQL = strSQL & ", FamilyHx = ''"
					End If
					strSQL = strSQL & ", FamilyHxDetail = '"& Cstr(newstr(Request.Form("txtFamilyHxDetail"))) & "'"
					If Request.Form("txtFamilyHxDetail") <> Request.Form("oldFamilyHxDetail") Then
						strSQL = strSQL & ",FamilyHxDetailUpdBy = '"& Cstr(UserRS("UserName"))&" "&Date&"'"
					End If
					
					
					'Set the Where clause
					strSQL = strSQL & " Where (ReferralID =" & Request.QueryString("Referral")&") "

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

					'Start building the SQL string to update insurance table
					strSQL = "UPDATE PreTxLClinical SET "

					'Add the value to the SQL string
					strSQL = strSQL & "LastChange = '"& Cstr(Date) & "'"
					strSQL = strSQL & ", VaricealBleed2weeks = '" &Cstr(Request.Form("txtVaricealBleed2weeks")) & "'"
					strSQL = strSQL & ", Ascites = '" &Cstr(Request.Form("txtAscites")) & "'"
					strSQL = strSQL & ", BactPeritonitis = '" &Cstr(Request.Form("txtBactPeritonitis")) & "'"
					strSQL = strSQL & ", PortalVein = '"& Cstr(Request.Form("txtPortalVein"))&"' "
					strSQL = strSQL & ", TIPSS = '"& Cstr(Request.Form("txtTIPSS"))&"' "

					'Set the Where clause
					strSQL = strSQL & " Where (ReferralID =" & Request.QueryString("Referral")&") "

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


					Set objRS = Server.CreateObject("ADODB.Recordset")
					objRS.Open "Select * from max_adm.qPreTxClinical Where (ReferralID =" & Request.QueryString("Referral")&")", oConn, 1, 3

					%>

					<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td><form action="riskFactors.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
									<input type="hidden" name="Action" value="Update">
							</td>
							<td>Last updated: <%=objRS("LastChange")%></td>
							<td><p>Organ: <font color="Red"><%=objRS("Organ")%></font></p></td>
							<td><p>Requested on: <font color="Red"><%=objRS("ReferralDate")%></font></p></td>
					</tr>
					</table>
					<hr color="#191995">
					<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table1">
						<tr>
							<td width="20%"><p><font face="Arial Black">Body Habitus</font></p></td>
							<td width="10%" bgcolor="#dbdbdb"><font color="Purple">Height:</td>
							<td width="15%"><input type=text name=txtCmHeight maxlength=6 size=6 value="<%=objRS("cmHeight")%>" ID="Text1">cm.</td>
							<td width="10%" align="right"><%If objRS("ftHeight")>0 Then
										Response.Write objRS("ftHeight")
										Response.Write " ft."
										Else
										Response.Write "&nbsp;"
									End If %></td>
							<td width="15%"><%If objRS("inHeight")>0 Then
										Response.Write objRS("inHeight")
										Response.Write " in."
										Else
										Response.Write "&nbsp;"
									End If %></td>

							<td width="30%" >
							<a href="javascript:void(0);"
							Name="BMI window" title="BMI Calculator"
							onClick=window.open("https://www.nhlbi.nih.gov/health/educational/lose_wt/BMI/bmi-m.htm","Ratting","width=1000,height=700,0,status=0,");>BMI Calculator</a></td>
						</tr>
						<tr></tr>
						<tr>
							<td ></td>
							<td bgcolor="#dbdbdb"><font color="Purple">Weight:</td>
							<td><input type=text name=txtKgWeight maxlength=5 size=5 value="<%=objRS("kgWeight")%>" ID="Text2">kg.</td>
							<td ></td>
							<td><%If objRS("lbsWeight")>0 Then
										Response.Write objRS("lbsWeight")
										Response.Write " lbs."
										Else
										Response.Write "&nbsp;"
									End If %>
									</td>
							<td><%If objRS("BMI")>0 Then
								Response.Write "BMI:"
								Response.Write Round(objRS("BMI"),1)
								End If%></td>
						</tr>
						<tr></tr>
						<tr>
							<td ></td>
							<td bgcolor="#dbdbdb">Weight </td>
							<td bgcolor="#dbdbdb">Range:</td>
							<td><input type=text name=txtWeightRange maxlength=17 size=8 value="<%=objRS("WeightRange")%>"></td>
							<td></td>
							<td></td>
						</tr>
					</table>
					<hr>
					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>	<td width="25%" bgcolor="#dbdbdb"><font color="Purple">Medical Condition</td>
								<td  width="75%"><Select name=txtMedCondition >
											<Option <% If objRS("MedCondition")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("MedCondition")="Not Hospitalized" Then Response.Write "Selected"%>>Not Hospitalized
											<Option <% If objRS("MedCondition")="In Intensive Care Unit" Then Response.Write "Selected"%>>In Intensive Care Unit
											<Option <% If objRS("MedCondition")="Hospitalized Not in ICU" Then Response.Write "Selected"%>>Hospitalized Not in ICU
											</Select></td>
						</tr>
					</table>
                    <Table border=0 cellpadding="0" cellspacing="0" width="100%">
					<tr></tr>
					<tr><td bgcolor="#dbdbdb" width="25%">Functional Status</td>
						<td width="75%"><%=objRS("FunctionStatus")%></td>
					</tr>
					</table>
					
					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
					
					<tr ></tr>
					<tr><td bgcolor="#dbdbdb" width="40%"><font color="Purple">Physical Capacity</td>
						<td width="60%"><Select name=txtPhyCapacity >
											<Option <% If objRS("PhyCapacity")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("PhyCapacity")="No Limitations" Then Response.Write "Selected"%>>No Limitations
											<Option <% If objRS("PhyCapacity")="Limited Mobility" Then Response.Write "Selected"%>>Limited Mobility
											<Option <% If objRS("PhyCapacity")="Wheelchair bound or more limited" Then Response.Write "Selected"%>>Wheelchair bound or more limited
											<Option <% If objRS("PhyCapacity")="Not Applicable (< 1 year old or hospitalized)" Then Response.Write "Selected"%>>Not Applicable (< 1 year old or hospitalized)
											<Option <% If objRS("PhyCapacity")="Unknown" Then Response.Write "Selected"%>>Unknown
											</Select></td>
						</tr>
				<tr ></tr>

					<tr>
						<td bgcolor="#dbdbdb"><font color="Purple">Patient on life support?</td>
						<td ><input type=radio name=txtLifeSupport value="Yes" <% If objRS("LifeSupport")="Yes" Then Response.Write "CHECKED"%>> Yes
								<input type=radio name=txtLifeSupport value="No" <% If objRS("LifeSupport")="No" Then Response.Write "CHECKED"%>> No
						</td>
					</tr>
					</table>

					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
					<tr>	<td width="10%"></td>
						<td ><font color="Purple">On Ventilator</td>
						<td ><input type=radio name=txtOnVentilator value="Yes" <% If objRS("OnVentilator")="Yes" Then Response.Write "CHECKED"%>> Yes
								<input type=radio name=txtOnVentilator value="No" <% If objRS("OnVentilator")="No" Then Response.Write "CHECKED"%>> No</td>
						<td align="right"><font color="Purple">Artificial Liver</td>
						<td ><input type=radio name=txtArtificialLiver value="Yes" <% If objRS("ArtificialLiver")="Yes" Then Response.Write "CHECKED"%>> Yes
								<input type=radio name=txtArtificialLiver value="No" <% If objRS("ArtificialLiver")="No" Then Response.Write "CHECKED"%>> No</td>
					</tr>
					<tr>
							<td></td>
							<td colspan="4" ><font color="Purple">Other Mechanism Specify:
							<input type=text name=txtOtherMechanism maxlength=50 size=50 value="<%=objRS("OtherMechanism")%>"></td>
					</tr>
					</table>
					<hr>
					
					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						
						<tr></tr>
						<tr>
							<td width="40%" bgcolor="#dbdbdb"><font color="Purple">Variceal bleeding within last two weeks</td>
							<td width="60%"><input type=radio name=txtVaricealBleed2weeks value="Yes" <% If objRS("VaricealBleed2weeks")="Yes" Then Response.Write "CHECKED"%>> Yes
								<input type=radio name=txtVaricealBleed2weeks value="No" <% If objRS("VaricealBleed2weeks")="No" Then Response.Write "CHECKED"%>> No
								<input type=radio name=txtVaricealBleed2weeks value="Unk" <% If objRS("VaricealBleed2weeks")="Unk" Then Response.Write "CHECKED"%>> Unk</td>
						</tr>
						<tr></tr>
						<tr>
							<td bgcolor="#dbdbdb">Ascites</td>
							<td><input type=radio name=txtAscites value="Yes" <% If objRS("Ascites")="Yes" Then Response.Write "CHECKED"%>> Yes
								<input type=radio name=txtAscites value="No" <% If objRS("Ascites")="No" Then Response.Write "CHECKED"%>> No
								<input type=radio name=txtAscites value="Unk" <% If objRS("Ascites")="Unk" Then Response.Write "CHECKED"%>> Unk</td>
						</tr>
						<tr></tr>
						<tr>
							<td bgcolor="#dbdbdb"><font color="Purple">Spontaneous bacterial peritonitis</td>
							<td><input type=radio name=txtBactPeritonitis value="Yes" <% If objRS("BactPeritonitis")="Yes" Then Response.Write "CHECKED"%>> Yes
								<input type=radio name=txtBactPeritonitis value="No" <% If objRS("BactPeritonitis")="No" Then Response.Write "CHECKED"%>> No
								<input type=radio name=txtBactPeritonitis value="Unk" <% If objRS("BactPeritonitis")="Unk" Then Response.Write "CHECKED"%>> Unk</td>
						</tr>
						
						<tr></tr>
						<tr>
							<td  bgcolor="#dbdbdb"><font color="Purple">History of portal vein thrombosis</td>
							<td ><input type=radio name=txtPortalVein value="Yes" <% If objRS("PortalVein")="Yes" Then Response.Write "CHECKED"%>> Yes
								<input type=radio name=txtPortalVein value="No" <% If objRS("PortalVein")="No" Then Response.Write "CHECKED"%>> No
								<input type=radio name=txtPortalVein value="Unk" <% If objRS("PortalVein")="Unk" Then Response.Write "CHECKED"%>> Unk</td>
						</tr>
						
						<tr></tr>
						<tr>
							<td  bgcolor="#dbdbdb"><font color="Purple">History of TIPSS</td>
							<td ><input type=radio name=txtTIPSS value="Yes" <% If objRS("TIPSS")="Yes" Then Response.Write "CHECKED"%>> Yes
								<input type=radio name=txtTIPSS value="No" <% If objRS("TIPSS")="No" Then Response.Write "CHECKED"%>> No
								<input type=radio name=txtTIPSS value="Unk" <% If objRS("TIPSS")="Unk" Then Response.Write "CHECKED"%>> Unk</td>
						</tr>
					</table>
					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr></tr>
						<tr>
							<td  bgcolor="#dbdbdb">Other Risk Factors:</td>
							<td  ><textarea rows=3 cols=60 name=txtOtherFactors><%=objRS("OtherFactors")%></textarea></td>
						</tr>
					</table>
					<hr>
					<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table12">
						<tr><td ><p><font face="Arial Black">Family History</font></p></td></tr>
						<tr>
							<td colspan="3"><input type=checkbox name="txtFamilyHx" value=1 <% If objRS("FamilyHx")="Unknown" Then Response.Write "CHECKED"%>>
							Unknown</td>
						</tr>
						<tr>
							<td width="20%" bgcolor="#dbdbdb">Condition</td>
							<td width="20%" bgcolor="#dbdbdb">Yes  No</td>
							<td width="40%" bgcolor="#dbdbdb">Description(include relation)</td>
						</tr>
						
						<tr>
							<td  >Heart problems/murmurs</td>
							<td ><input type=radio name=txtFamilyHeartPb value="Yes" <% If objRS("FamilyHeartPb")="Yes" Then Response.Write "CHECKED"%> ID="Radio22">
								<input type=radio name=txtFamilyHeartPb value="No" <% If objRS("FamilyHeartPb")="No" Then Response.Write "CHECKED"%> ID="Radio23"></td>
							<td><input type=text name=txtFamilyHeartPbDetail  size=40 value="<%=objRS("FamilyHeartPbDetail")%>" ></td>
						</tr>
						<tr>
							<td  >Allergy</td>
							<td ><input type=radio name=txtFamilyAllergy value="Yes" <% If objRS("FamilyAllergy")="Yes" Then Response.Write "CHECKED"%> ID="Radio24">
								<input type=radio name=txtFamilyAllergy value="No" <% If objRS("FamilyAllergy")="No" Then Response.Write "CHECKED"%> ID="Radio25"></td>
							<td><input type=text name=txtFamilyAllergyDetail  size=40 value="<%=objRS("FamilyAllergyDetail")%>" ID="Text7"></td>
						</tr>
						<tr>
							<td  >Diabetes</td>
							<td ><input type=radio name=txtFamilyDiabetes value="Yes" <% If objRS("FamilyDiabetes")="Yes" Then Response.Write "CHECKED"%> ID="Radio26">
								<input type=radio name=txtFamilyDiabetes value="No" <% If objRS("FamilyDiabetes")="No" Then Response.Write "CHECKED"%> ID="Radio27"></td>
							<td><input type=text name=txtFamilyDiabetesDetail  size=40 value="<%=objRS("FamilyDiabetesDetail")%>" ID="Text8"></td>
						</tr>
						<tr>
							<td  >Cancer</td>
							<td ><input type=radio name=txtFamilyCancer value="Yes" <% If objRS("FamilyCancer")="Yes" Then Response.Write "CHECKED"%> ID="Radio28">
								<input type=radio name=txtFamilyCancer value="No" <% If objRS("FamilyCancer")="No" Then Response.Write "CHECKED"%> ID="Radio29"></td>
							<td><input type=text name=txtFamilyCancerDetail  size=40 value="<%=objRS("FamilyCancerDetail")%>" ID="Text9"></td>
						</tr>
						<tr>
							<td  >Bleeding disorders</td>
							<td ><input type=radio name=txtFamilyBleeding value="Yes" <% If objRS("FamilyBleeding")="Yes" Then Response.Write "CHECKED"%> ID="Radio30">
								<input type=radio name=txtFamilyBleeding value="No" <% If objRS("FamilyBleeding")="No" Then Response.Write "CHECKED"%> ID="Radio31"></td>
							<td><input type=text name=txtFamilyBleedingDetail  size=40 value="<%=objRS("FamilyBleedingDetail")%>" ID="Text10"></td>
						</tr>
						<tr>
							<td  >Neurological disorders</td>
							<td ><input type=radio name=txtFamilyNeurological value="Yes" <% If objRS("FamilyNeurological")="Yes" Then Response.Write "CHECKED"%> ID="Radio70">
								<input type=radio name=txtFamilyNeurological value="No" <% If objRS("FamilyNeurological")="No" Then Response.Write "CHECKED"%> ID="Radio71"></td>
							<td><input type=text name=txtFamilyNeurologicalDetail  size=40 value="<%=objRS("FamilyNeurologicalDetail")%>" ID="Text30"></td>
						</tr>
						<tr>
							<td  >Anesthesia problems</td>
							<td ><input type=radio name=txtFamilyAnesthesiaPb value="Yes" <% If objRS("FamilyAnesthesiaPb")="Yes" Then Response.Write "CHECKED"%> ID="Radio32">
								<input type=radio name=txtFamilyAnesthesiaPb value="No" <% If objRS("FamilyAnesthesiaPb")="No" Then Response.Write "CHECKED"%> ID="Radio33"></td>
							<td><input type=text name=txtFamilyAnesthesiaPbDetail  size=40 value="<%=objRS("FamilyAnesthesiaPbDetail")%>" ID="Text11"></td>
						</tr>
						<tr>
							<td  >Liver disease</td>
							<td ><input type=radio name=txtFamilyLiverDz value="Yes" <% If objRS("FamilyLiverDz")="Yes" Then Response.Write "CHECKED"%> ID="Radio34">
								<input type=radio name=txtFamilyLiverDz value="No" <% If objRS("FamilyLiverDz")="No" Then Response.Write "CHECKED"%> ID="Radio35"></td>
							<td><input type=text name=txtFamilyLiverDzDetail  size=40 value="<%=objRS("FamilyLiverDzDetail")%>" ID="Text12"></td>
						</tr>
						<tr>
							<td  >Renal disease</td>
							<td ><input type=radio name=txtFamilyRenalDz value="Yes" <% If objRS("FamilyRenalDz")="Yes" Then Response.Write "CHECKED"%> ID="Radio36">
								<input type=radio name=txtFamilyRenalDz value="No" <% If objRS("FamilyRenalDz")="No" Then Response.Write "CHECKED"%> ID="Radio37"></td>
							<td><input type=text name=txtFamilyRenalDzDetail  size=40 value="<%=objRS("FamilyRenalDzDetail")%>" ID="Text13"></td>
						</tr>
						<tr><td colspan="3">Other Family History:<textarea rows=6 cols=80 style="font:10pt Arial" name=txtFamilyHxDetail ><%=objRS("FamilyHxDetail")%></textarea>
							<input type=hidden name=oldFamilyHxDetail value="<%=objRS("FamilyHxDetail")%>">
							<%If Len(objRS("FamilyHxDetailUpdBy")) > 0 Then Response.Write "<br><font size=1>entered by: "&objRS("FamilyHxDetailUpdBy")%>
							</tr>
					</table>
					<hr>
					<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td>
								<%If FullAccess then%>
								<input type=submit name=btnSubmit value="Save">
								<Input Type="reset" Value="Reset">
								<%end If%>
							</form></td>
						</tr>
					</table>

				<%	'Close and dereference database objects

					objRS.Close
					Set objRS = Nothing
				

' *******************************************************************************************************
' * Step2: Display the Lab data of a selected Liver Recipient from scroll bar
' *******************************************************************************************************
			ElseIf not objRS2("PatientType")="Donor" and objRS2("Organ")="Intestine" Then

			If Request.Form("Action") = "Update" Then

					'Set required variables
					adCmdText = 1

					'Start building the SQL string to update insurance table
					strSQL = "UPDATE PreTxClinical SET "

					'Add the value to the SQL string
					strSQL = strSQL & " LastChange = '"& Cstr(Date) & "' "

					strSQL = strSQL & ", MedCondition = '"& Cstr(Request.Form("txtMedCondition")) & "'"
					strSQL = strSQL & ", LifeSupport = '"& Cstr(Request.Form("txtLifeSupport")) & "'"
					strSQL = strSQL & ", OnVentilator = '"& Cstr(Request.Form("txtOnVentilator")) & "'"
					strSQL = strSQL & ", FunctionStatus = '"& Cstr(Request.Form("txtFunctionStatus")) & "'"
					strSQL = strSQL & ", ArtificialLiver = '"& Cstr(Request.Form("txtArtificialLiver")) & "'"
					strSQL = strSQL & ", OtherMechanism = '"& Cstr(newstr(Request.Form("txtOtherMechanism"))) & "'"
					strSQL = strSQL & ", OtherFactors = '"& Cstr(newstr(Request.Form("txtOtherFactors"))) & "'"
					strSQL = strSQL & ", WeightRange= '"& Cstr(Request.Form("txtWeightRange")) & "'"
					
					If Len(Request.Form("txtCmHeight"))=0 Then
						strSQL = strSQL & ", inHeight = Null"
						strSQL = strSQL & ", ftHeight = Null"
						strSQL = strSQL & ", cmHeight = Null"
					Else
						strSQL = strSQL & ", cmHeight = "& CDbl(Request.Form("txtCmHeight"))
						strSQL = strSQL & ", ftHeight = " &CInt(Fix(Request.Form("txtCmHeight") / 30.48))
						strSQL = strSQL & ", inHeight = " &CInt(((Request.Form("txtCmHeight") /30.48)-Fix(Request.Form("txtCmHeight") / 30.48))*12)

					End If
					If Len(Request.Form("txtKgWeight"))=0 Then
						strSQL = strSQL & ", lbsWeight = Null"
						strSQL = strSQL & ", kgWeight = Null"
						strSQL = strSQL & ", BMI = Null"
					Else
						strSQL = strSQL & ", kgWeight = "& CDbl(Request.Form("txtKgWeight"))
						strSQL = strSQL & ", lbsWeight = " &CInt(Request.Form("txtKgWeight")*2.20462262185)
						If Len(Request.Form("txtCmHeight"))=0 Then
						strSQL = strSQL & ", BMI = Null"
						Else
							strSQL = strSQL & ", BMI = " &CDbl(Request.Form("txtKgWeight")/Request.Form("txtCmHeight")/Request.Form("txtCmHeight")*10000)
						End If
					End If
					strSQL = strSQL & ", FamilyHeartPb = '" &Cstr(Request.Form("txtFamilyHeartPb")) & "'"
					strSQL = strSQL & ", FamilyHeartPbDetail = '" &Cstr(Request.Form("txtFamilyHeartPbDetail")) & "'"
					strSQL = strSQL & ", FamilyAllergy = '" &Cstr(Request.Form("txtFamilyAllergy")) & "'"
					strSQL = strSQL & ", FamilyAllergyDetail = '" &Cstr(Request.Form("txtFamilyAllergyDetail")) & "'"
					strSQL = strSQL & ", FamilyDiabetes = '" &Cstr(Request.Form("txtFamilyDiabetes")) & "'"
					strSQL = strSQL & ", FamilyDiabetesDetail = '" &Cstr(Request.Form("txtFamilyDiabetesDetail")) & "'"
					strSQL = strSQL & ", FamilyCancer = '" &Cstr(Request.Form("txtFamilyCancer")) & "'"
					strSQL = strSQL & ", FamilyCancerDetail = '" &Cstr(Request.Form("txtFamilyCancerDetail")) & "'"
					strSQL = strSQL & ", FamilyBleeding = '" &Cstr(Request.Form("txtFamilyBleeding")) & "'"
					strSQL = strSQL & ", FamilyBleedingDetail = '" &Cstr(Request.Form("txtFamilyBleedingDetail")) & "'"
					strSQL = strSQL & ", FamilyNeurological = '" &Cstr(Request.Form("txtFamilyNeurological")) & "'"
					strSQL = strSQL & ", FamilyNeurologicalDetail = '" &Cstr(Request.Form("txtFamilyNeurologicalDetail")) & "'"
					strSQL = strSQL & ", FamilyAnesthesiaPb = '" &Cstr(Request.Form("txtFamilyAnesthesiaPb")) & "'"
					strSQL = strSQL & ", FamilyAnesthesiaPbDetail = '" &Cstr(Request.Form("txtFamilyAnesthesiaPbDetail")) & "'"
					strSQL = strSQL & ", FamilyLiverDz = '" &Cstr(Request.Form("txtFamilyLiverDz")) & "'"
					strSQL = strSQL & ", FamilyLiverDzDetail = '" &Cstr(Request.Form("txtFamilyLiverDzDetail")) & "'"
					strSQL = strSQL & ", FamilyRenalDz = '" &Cstr(Request.Form("txtFamilyRenalDz")) & "'"
					strSQL = strSQL & ", FamilyRenalDzDetail = '" &Cstr(Request.Form("txtFamilyRenalDzDetail")) & "'"
					If Request.Form("txtFamilyHx") = "1" then
					strSQL = strSQL & ", FamilyHx = 'Unknown'"
					Else
					strSQL = strSQL & ", FamilyHx = ''"
					End If
					strSQL = strSQL & ", FamilyHxDetail = '"& Cstr(newstr(Request.Form("txtFamilyHxDetail"))) & "'"
					If Request.Form("txtFamilyHxDetail") <> Request.Form("oldFamilyHxDetail") Then
						strSQL = strSQL & ",FamilyHxDetailUpdBy = '"& Cstr(UserRS("UserName"))&" "&Date&"'"
					End If
					
					'Set the Where clause
					strSQL = strSQL & " Where (ReferralID =" & Request.QueryString("Referral")&") "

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

					'Start building the SQL string to update insurance table
					strSQL = "UPDATE max_adm.PreTxIntestineClinical SET "

					'Add the value to the SQL string
					strSQL = strSQL & "LastChange = '"& Cstr(Date) & "'"
					strSQL = strSQL & ", ExhVascAccess = '" &Cstr(Request.Form("txtExhVascAccess")) & "'"
					strSQL = strSQL & ", Neoplasm = '" &Cstr(Request.Form("txtNeoplasm")) & "'"
					strSQL = strSQL & ", LDysfunction = '" &Cstr(Request.Form("txtLDysfunction")) & "'"
					strSQL = strSQL & ", PortoVeinThromb = '"& Cstr(Request.Form("txtPortoVeinThromb"))&"' "
					strSQL = strSQL & ", TIPSS = '"& Cstr(Request.Form("txtTIPSS"))&"' "

					'Set the Where clause
					strSQL = strSQL & " Where (ReferralID =" & Request.QueryString("Referral")&") "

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

                    Set objRS = Server.CreateObject("ADODB.Recordset")
					objRS.Open "Select * from max_adm.qIPreTxClinical Where (ReferralID =" & Request.QueryString("Referral")&")", oConn, 1, 3

					%>

					<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table3">
						<tr>
							<td><form action="riskFactors.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form1">
									<input type="hidden" name="Action" value="Update" ID="Hidden1">
							</td>
							<td>Last updated: <%=objRS("LastChange")%></td>
							<td><p>Organ: <font color="Red"><%=objRS("Organ")%></font></p></td>
							<td><p>Requested on: <font color="Red"><%=objRS("ReferralDate")%></font></p></td>
					</tr>
					</table>
					<hr color="#191995">
					<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table4">
						<tr>
							<td width="20%"><p><font face="Arial Black">Body Habitus</font></p></td>
							<td width="10%" bgcolor="#dbdbdb"><font color="Purple">Height:</td>
							<td width="15%"><input type=text name=txtCmHeight maxlength=6 size=6 value="<%=objRS("cmHeight")%>" ID="Text3">cm.</td>
							<td width="10%" align="right"><%If objRS("ftHeight")>0 Then
										Response.Write objRS("ftHeight")
										Response.Write " ft."
										Else
										Response.Write "&nbsp;"
									End If %></td>
							<td width="15%"><%If objRS("inHeight")>0 Then
										Response.Write objRS("inHeight")
										Response.Write " in."
										Else
										Response.Write "&nbsp;"
									End If %></td>

							<td width="30%" >
							<a href="javascript:void(0);"
							Name="BMI window" title="BMI Calculator"
							onClick=window.open("https://www.nhlbi.nih.gov/health/educational/lose_wt/BMI/bmi-m.htm","Ratting","width=1000,height=700,0,status=0,");>BMI Calculator</a></td>
						</tr>
						<tr></tr>
						<tr>
							<td ></td>
							<td bgcolor="#dbdbdb"><font color="Purple">Weight:</td>
							<td><input type=text name=txtKgWeight maxlength=5 size=5 value="<%=objRS("kgWeight")%>" ID="Text4">kg.</td>
							<td ></td>
							<td><%If objRS("lbsWeight")>0 Then
										Response.Write objRS("lbsWeight")
										Response.Write " lbs."
										Else
										Response.Write "&nbsp;"
									End If %>
									</td>
							<td><%If objRS("BMI")>0 Then
								Response.Write "BMI:"
								Response.Write Round(objRS("BMI"),1)
								End If%></td>
						</tr>
						<tr></tr>
						<tr>
							<td ></td>
							<td bgcolor="#dbdbdb">Weight </td>
							<td bgcolor="#dbdbdb">Range:</td>
							<td><input type=text name=txtWeightRange maxlength=17 size=8 value="<%=objRS("WeightRange")%>" ID="Text5"></td>
							<td></td>
							<td></td>
						</tr>
					</table>
					<hr>
					<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table5">
						<tr>	<td width="25%" bgcolor="#dbdbdb"><font color="Purple">Medical Condition</td>
								<td  width="75%"><Select name=txtMedCondition ID="Select1">
											<Option <% If objRS("MedCondition")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("MedCondition")="Not Hospitalized" Then Response.Write "Selected"%>>Not Hospitalized
											<Option <% If objRS("MedCondition")="In Intensive Care Unit" Then Response.Write "Selected"%>>In Intensive Care Unit
											<Option <% If objRS("MedCondition")="Hospitalized Not in ICU" Then Response.Write "Selected"%>>Hospitalized Not in ICU
											</Select></td>
						</tr>
					</table>

					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
					<tr></tr>
					<tr><td bgcolor="#dbdbdb" width="65%"><font color="Purple">Functional Status</td>
						<td width="35%"></td>
					</tr>
					</table>

					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
					<tr ></tr>
					<tr>	<td colspan="2"><Select name=txtFunctionStatus >
											<Option <% If objRS("FunctionStatus")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("FunctionStatus")="100%-Normal, no complaints, no evidence of disease" Then Response.Write "Selected"%>>100%-Normal, no complaints, no evidence of disease
											<Option <% If objRS("FunctionStatus")="90%-Able to carry on normal activity: minor symptoms of disease" Then Response.Write "Selected"%>>90%-Able to carry on normal activity: minor symptoms of disease
											<Option <% If objRS("FunctionStatus")="80%-Normal activity with effort: some symptoms of disease" Then Response.Write "Selected"%>>80%-Normal activity with effort: some symptoms of disease
											<Option <% If objRS("FunctionStatus")="70%-Cares for self: unable to carry on normal activity or active work" then response.Write "Selected"%>>70%-Cares for self: unable to carry on normal activity or active work
											<Option <% If objRS("FunctionStatus")="60%-Requires occasional assistance but is able to care for needs" then response.Write "Selected"%>>60%-Requires occasional assistance but is able to care for needs
											<Option <% If objRS("FunctionStatus")="50%-Requires considerable assistance and frequent medical care" then response.Write "Selected"%>>50%-Requires considerable assistance and frequent medical care
											<Option <% If objRS("FunctionStatus")="40%-Disabled: requires special care and assistance" then response.Write "Selected"%>>40%-Disabled: requires special care and assistance
											<Option <% If objRS("FunctionStatus")="30%-Severely disabled: hospitalization is indicated, death not imminent" then response.Write "Selected"%>>30%-Severely disabled: hospitalization is indicated, death not imminent
											<Option <% If objRS("FunctionStatus")="20%-Very sick, hospitalization necessary: active treatment necessary" then response.Write "Selected"%>>20%-Very sick, hospitalization necessary: active treatment necessary
											<Option <% If objRS("FunctionStatus")="10%-Moribund, fatal processes progressing rapidly" then response.Write "Selected"%>>10%-Moribund, fatal processes progressing rapidly
											<Option <% If objRS("FunctionStatus")="Unknown" Then Response.Write "Selected"%>>Unknown
											</Select></td>
					</tr>
					
				<tr ></tr>

					<tr>
						<td bgcolor="#dbdbdb"><font color="Purple">Patient on life support?</td>
						<td ><input type=radio name=txtLifeSupport value="Yes" <% If objRS("LifeSupport")="Yes" Then Response.Write "CHECKED"%> ID="Radio1"> Yes
								<input type=radio name=txtLifeSupport value="No" <% If objRS("LifeSupport")="No" Then Response.Write "CHECKED"%> ID="Radio2"> No
						</td>
					</tr>
					</table>

					<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table8">
					<tr>	<td width="10%"></td>
						<td ><font color="Purple">On Ventilator</td>
						<td ><input type=radio name=txtOnVentilator value="Yes" <% If objRS("OnVentilator")="Yes" Then Response.Write "CHECKED"%> ID="Radio3"> Yes
								<input type=radio name=txtOnVentilator value="No" <% If objRS("OnVentilator")="No" Then Response.Write "CHECKED"%> ID="Radio4"> No</td>
						<td align="right"><font color="Purple">Artificial Liver</td>
						<td ><input type=radio name=txtArtificialLiver value="Yes" <% If objRS("ArtificialLiver")="Yes" Then Response.Write "CHECKED"%> ID="Radio5"> Yes
								<input type=radio name=txtArtificialLiver value="No" <% If objRS("ArtificialLiver")="No" Then Response.Write "CHECKED"%> ID="Radio6"> No</td>
					</tr>
					<tr>
							<td></td>
							<td colspan="4" ><font color="Purple">Other Mechanism Specify:
							<input type=text name=txtOtherMechanism maxlength=50 size=50 value="<%=objRS("OtherMechanism")%>" ID="Text6"></td>
					</tr>
					</table>
					<hr>
					<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table9">
						
						<tr></tr>
						<tr>
							<td width="40%" bgcolor="#dbdbdb">Exhausted Vascular Access</td>
							<td width="60%"><input type=radio name=txtExhVascAccess value="Yes" <% If objRS("ExhVascAccess")="Yes" Then Response.Write "CHECKED"%> ID="Radio7"> Yes
								<input type=radio name=txtExhVascAccess value="No" <% If objRS("ExhVascAccess")="No" Then Response.Write "CHECKED"%> ID="Radio8"> No
								<input type=radio name=txtExhVascAccess value="Unk" <% If objRS("ExhVascAccess")="Unk" Then Response.Write "CHECKED"%> ID="Radio9"> Unk</td>
						</tr>
						<tr></tr>
						<tr>
							<td bgcolor="#dbdbdb">Liver Dysfunction </td>
							<td><input type=radio name=txtLDysfunction  value="Yes" <% If objRS("LDysfunction")="Yes" Then Response.Write "CHECKED"%> ID="Radio10"> Yes
								<input type=radio name=txtLDysfunction  value="No" <% If objRS("LDysfunction")="No" Then Response.Write "CHECKED"%> ID="Radio11"> No
								<input type=radio name=txtLDysfunction  value="Unk" <% If objRS("LDysfunction")="Unk" Then Response.Write "CHECKED"%> ID="Radio12"> Unk</td>
						</tr>
						<tr></tr>
						<tr>
							<td bgcolor="#dbdbdb">Intestine Neoplasm</td>
							<td><input type=radio name=txtNeoplasm value="Yes" <% If objRS("Neoplasm")="Yes" Then Response.Write "CHECKED"%> ID="Radio13"> Yes
								<input type=radio name=txtNeoplasm value="No" <% If objRS("Neoplasm")="No" Then Response.Write "CHECKED"%> ID="Radio14"> No
								<input type=radio name=txtNeoplasm value="Unk" <% If objRS("Neoplasm")="Unk" Then Response.Write "CHECKED"%> ID="Radio15"> Unk</td>
						</tr>
						
						<tr></tr>
						<tr>
							<td  bgcolor="#dbdbdb">History of portomesenteric vein thrombosis</td>
							<td ><input type=radio name=txtPortoVeinThromb value="Yes" <% If objRS("PortoVeinThromb")="Yes" Then Response.Write "CHECKED"%> ID="Radio16"> Yes
								<input type=radio name=txtPortoVeinThromb value="No" <% If objRS("PortoVeinThromb")="No" Then Response.Write "CHECKED"%> ID="Radio17"> No
								<input type=radio name=txtPortoVeinThromb value="Unk" <% If objRS("PortoVeinThromb")="Unk" Then Response.Write "CHECKED"%> ID="Radio18"> Unk</td>
						</tr>
						
						<tr></tr>
						<tr>
							<td  bgcolor="#dbdbdb">History of TIPSS</td>
							<td ><input type=radio name=txtTIPSS value="Yes" <% If objRS("TIPSS")="Yes" Then Response.Write "CHECKED"%> ID="Radio19"> Yes
								<input type=radio name=txtTIPSS value="No" <% If objRS("TIPSS")="No" Then Response.Write "CHECKED"%> ID="Radio20"> No
								<input type=radio name=txtTIPSS value="Unk" <% If objRS("TIPSS")="Unk" Then Response.Write "CHECKED"%> ID="Radio21"> Unk</td>
						</tr>
					</table>
					<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table10">
						<tr></tr>
						<tr>
							<td  bgcolor="#dbdbdb">Other Risk Factors:</td>
							<td  ><textarea rows=3 cols=60 name=txtOtherFactors ID="Textarea1"><%=objRS("OtherFactors")%></textarea></td>
						</tr>
					</table>
					<hr>
					<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table13">
						<tr><td ><p><font face="Arial Black">Family History</font></p></td></tr>
						<tr>
							<td colspan="3"><input type=checkbox name="txtFamilyHx" value=1 <% If objRS("FamilyHx")="Unknown" Then Response.Write "CHECKED"%>>
							Unknown</td>
						</tr>
						<tr>
							<td width="20%" bgcolor="#dbdbdb">Condition</td>
							<td width="20%" bgcolor="#dbdbdb">Yes  No</td>
							<td width="40%" bgcolor="#dbdbdb">Description(include relation)</td>
						</tr>
						
						<tr>
							<td  >Heart problems/murmurs</td>
							<td ><input type=radio name=txtFamilyHeartPb value="Yes" <% If objRS("FamilyHeartPb")="Yes" Then Response.Write "CHECKED"%> ID="Radio38">
								<input type=radio name=txtFamilyHeartPb value="No" <% If objRS("FamilyHeartPb")="No" Then Response.Write "CHECKED"%> ID="Radio39"></td>
							<td><input type=text name=txtFamilyHeartPbDetail  size=40 value="<%=objRS("FamilyHeartPbDetail")%>" ID="Text14"></td>
						</tr>
						<tr>
							<td  >Allergy</td>
							<td ><input type=radio name=txtFamilyAllergy value="Yes" <% If objRS("FamilyAllergy")="Yes" Then Response.Write "CHECKED"%> ID="Radio40">
								<input type=radio name=txtFamilyAllergy value="No" <% If objRS("FamilyAllergy")="No" Then Response.Write "CHECKED"%> ID="Radio41"></td>
							<td><input type=text name=txtFamilyAllergyDetail  size=40 value="<%=objRS("FamilyAllergyDetail")%>" ID="Text15"></td>
						</tr>
						<tr>
							<td  >Diabetes</td>
							<td ><input type=radio name=txtFamilyDiabetes value="Yes" <% If objRS("FamilyDiabetes")="Yes" Then Response.Write "CHECKED"%> ID="Radio42">
								<input type=radio name=txtFamilyDiabetes value="No" <% If objRS("FamilyDiabetes")="No" Then Response.Write "CHECKED"%> ID="Radio43"></td>
							<td><input type=text name=txtFamilyDiabetesDetail  size=40 value="<%=objRS("FamilyDiabetesDetail")%>" ID="Text16"></td>
						</tr>
						<tr>
							<td  >Cancer</td>
							<td ><input type=radio name=txtFamilyCancer value="Yes" <% If objRS("FamilyCancer")="Yes" Then Response.Write "CHECKED"%> ID="Radio44">
								<input type=radio name=txtFamilyCancer value="No" <% If objRS("FamilyCancer")="No" Then Response.Write "CHECKED"%> ID="Radio45"></td>
							<td><input type=text name=txtFamilyCancerDetail  size=40 value="<%=objRS("FamilyCancerDetail")%>" ID="Text17"></td>
						</tr>
						<tr>
							<td  >Bleeding disorders</td>
							<td ><input type=radio name=txtFamilyBleeding value="Yes" <% If objRS("FamilyBleeding")="Yes" Then Response.Write "CHECKED"%> ID="Radio46">
								<input type=radio name=txtFamilyBleeding value="No" <% If objRS("FamilyBleeding")="No" Then Response.Write "CHECKED"%> ID="Radio47"></td>
							<td><input type=text name=txtFamilyBleedingDetail  size=40 value="<%=objRS("FamilyBleedingDetail")%>" ID="Text18"></td>
						</tr>
						<tr>
							<td  >Neurological disorders</td>
							<td ><input type=radio name=txtFamilyNeurological value="Yes" <% If objRS("FamilyNeurological")="Yes" Then Response.Write "CHECKED"%> ID="Radio72">
								<input type=radio name=txtFamilyNeurological value="No" <% If objRS("FamilyNeurological")="No" Then Response.Write "CHECKED"%> ID="Radio73"></td>
							<td><input type=text name=txtFamilyNeurologicalDetail  size=40 value="<%=objRS("FamilyNeurologicalDetail")%>" ID="Text31"></td>
						</tr>
						<tr>
							<td  >Anesthesia problems</td>
							<td ><input type=radio name=txtFamilyAnesthesiaPb value="Yes" <% If objRS("FamilyAnesthesiaPb")="Yes" Then Response.Write "CHECKED"%> ID="Radio48">
								<input type=radio name=txtFamilyAnesthesiaPb value="No" <% If objRS("FamilyAnesthesiaPb")="No" Then Response.Write "CHECKED"%> ID="Radio49"></td>
							<td><input type=text name=txtFamilyAnesthesiaPbDetail  size=40 value="<%=objRS("FamilyAnesthesiaPbDetail")%>" ID="Text19"></td>
						</tr>
						<tr>
							<td  >Liver disease</td>
							<td ><input type=radio name=txtFamilyLiverDz value="Yes" <% If objRS("FamilyLiverDz")="Yes" Then Response.Write "CHECKED"%> ID="Radio50">
								<input type=radio name=txtFamilyLiverDz value="No" <% If objRS("FamilyLiverDz")="No" Then Response.Write "CHECKED"%> ID="Radio51"></td>
							<td><input type=text name=txtFamilyLiverDzDetail  size=40 value="<%=objRS("FamilyLiverDzDetail")%>" ID="Text20"></td>
						</tr>
						<tr>
							<td  >Renal disease</td>
							<td ><input type=radio name=txtFamilyRenalDz value="Yes" <% If objRS("FamilyRenalDz")="Yes" Then Response.Write "CHECKED"%> ID="Radio52">
								<input type=radio name=txtFamilyRenalDz value="No" <% If objRS("FamilyRenalDz")="No" Then Response.Write "CHECKED"%> ID="Radio53"></td>
							<td><input type=text name=txtFamilyRenalDzDetail  size=40 value="<%=objRS("FamilyRenalDzDetail")%>" ID="Text21"></td>
						</tr>
						<tr><td colspan="3">Other Family History:<textarea rows=6 cols=80 style="font:10pt Arial" name=txtFamilyHxDetail ><%=objRS("FamilyHxDetail")%></textarea>
							<input type=hidden name=oldFamilyHxDetail value="<%=objRS("FamilyHxDetail")%>">
							<%If Len(objRS("FamilyHxDetailUpdBy")) > 0 Then Response.Write "<br><font size=1>entered by: "&objRS("FamilyHxDetailUpdBy")%>
							</tr>
					</table>
					<hr>
					<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table11">
						<tr>
							<td>
								<%If FullAccess then%>
								<input type=submit name=btnSubmit value="Save" ID="Submit1">
								<Input Type="reset" Value="Reset" ID="Reset1" NAME="Reset1">
								<%end If%>
							</form></td>
						</tr>
					</table>

				<%	'Close and dereference database objects

					objRS.Close
					Set objRS = Nothing
					Set objParm = Nothing
					Set objCmd3 = Nothing


' *******************************************************************************************************
' * Step3: Display the Lab data of a selected K/P Recipient from scroll bar
' *******************************************************************************************************
			ElseIf not objRS2("PatientType")="Donor"  and (objRS2("Organ")="Kidney" or objRS2("Organ")="Pancreas" or objRS2("Organ")="Pancreas Islet" or objRS2("Organ")="Kidney&Pancreas" or objRS2("Organ")="Kidney&Pancreas Islet") Then
				If Request.Form("Action") = "Update" Then

					'Set required variables
					adCmdText = 1

					'Start building the SQL string to update insurance table
					strSQL = "UPDATE PreTxClinical SET "

					'Add the value to the SQL string
					strSQL = strSQL & " LastChange = '"& Cstr(Date) & "' "

					strSQL = strSQL & ", MedCondition = '"& Cstr(Request.Form("txtMedCondition")) & "'"
					strSQL = strSQL & ", FunctionStatus = '"& Cstr(Request.Form("txtFunctionStatus")) & "'"
					strSQL = strSQL & ", PhyCapacity = '"& Cstr(Request.Form("txtPhyCapacity")) & "'"
					strSQL = strSQL & ", OtherFactors = '"& Cstr(newstr(Request.Form("txtOtherFactors"))) & "'"
					If Len(Request.Form("txtHeightCm"))>0 Then
						
						strSQL = strSQL & ", cmHeight = "& CDbl(Request.Form("txtHeightCm"))
						strSQL = strSQL & ", ftHeight = " &CInt(Fix(Request.Form("txtHeightCm") / 30.48))
						strSQL = strSQL & ", inHeight = " &CInt(((Request.Form("txtHeightCm") /30.48)-Fix(Request.Form("txtHeightCm") / 30.48))*12)

					End If
					If Len(Request.Form("txtWeightKg"))>0 Then
						
						strSQL = strSQL & ", kgWeight = "& CDbl(Request.Form("txtWeightKg"))
						strSQL = strSQL & ", lbsWeight = " &CInt(Request.Form("txtWeightKg")*2.20462262185)
						If Len(Request.Form("txtHeightCm"))>0 Then
							strSQL = strSQL & ", BMI = " &CDbl(Request.Form("txtWeightKg")/Request.Form("txtHeightCm")/Request.Form("txtHeightCm")*10000)
						End If
					End If
					strSQL = strSQL & ", FamilyHeartPb = '" &Cstr(Request.Form("txtFamilyHeartPb")) & "'"
					strSQL = strSQL & ", FamilyHeartPbDetail = '" &Cstr(Request.Form("txtFamilyHeartPbDetail")) & "'"
					strSQL = strSQL & ", FamilyAllergy = '" &Cstr(Request.Form("txtFamilyAllergy")) & "'"
					strSQL = strSQL & ", FamilyAllergyDetail = '" &Cstr(Request.Form("txtFamilyAllergyDetail")) & "'"
					strSQL = strSQL & ", FamilyDiabetes = '" &Cstr(Request.Form("txtFamilyDiabetes")) & "'"
					strSQL = strSQL & ", FamilyDiabetesDetail = '" &Cstr(Request.Form("txtFamilyDiabetesDetail")) & "'"
					strSQL = strSQL & ", FamilyCancer = '" &Cstr(Request.Form("txtFamilyCancer")) & "'"
					strSQL = strSQL & ", FamilyCancerDetail = '" &Cstr(Request.Form("txtFamilyCancerDetail")) & "'"
					strSQL = strSQL & ", FamilyBleeding = '" &Cstr(Request.Form("txtFamilyBleeding")) & "'"
					strSQL = strSQL & ", FamilyBleedingDetail = '" &Cstr(Request.Form("txtFamilyBleedingDetail")) & "'"
					strSQL = strSQL & ", FamilyNeurological = '" &Cstr(Request.Form("txtFamilyNeurological")) & "'"
					strSQL = strSQL & ", FamilyNeurologicalDetail = '" &Cstr(Request.Form("txtFamilyNeurologicalDetail")) & "'"
					strSQL = strSQL & ", FamilyAnesthesiaPb = '" &Cstr(Request.Form("txtFamilyAnesthesiaPb")) & "'"
					strSQL = strSQL & ", FamilyAnesthesiaPbDetail = '" &Cstr(Request.Form("txtFamilyAnesthesiaPbDetail")) & "'"
					strSQL = strSQL & ", FamilyLiverDz = '" &Cstr(Request.Form("txtFamilyLiverDz")) & "'"
					strSQL = strSQL & ", FamilyLiverDzDetail = '" &Cstr(Request.Form("txtFamilyLiverDzDetail")) & "'"
					strSQL = strSQL & ", FamilyRenalDz = '" &Cstr(Request.Form("txtFamilyRenalDz")) & "'"
					strSQL = strSQL & ", FamilyRenalDzDetail = '" &Cstr(Request.Form("txtFamilyRenalDzDetail")) & "'"
					If Len(Request.Form("cboNutritionistAssmtBy"))>0 and Len(Request.Form("txtNutritionistAssmtDate"))>0 Then
					    strSQL = strSQL & ", NutritionistAssmtBy = '" &Cstr(Request.Form("cboNutritionistAssmtBy")) & "'"
					    strSQL = strSQL & ", NutritionistAssmtDate = '" &Cstr(Request.Form("txtNutritionistAssmtDate")) & "'"
					End If
					If Request.Form("txtFamilyHx") = "1" then
					strSQL = strSQL & ", FamilyHx = 'Unknown'"
					Else
					strSQL = strSQL & ", FamilyHx = ''"
					End If
					strSQL = strSQL & ", FamilyHxDetail = '"& Cstr(newstr(Request.Form("txtFamilyHxDetail"))) & "'"
					If Request.Form("txtFamilyHxDetail") <> Request.Form("oldFamilyHxDetail") Then
						strSQL = strSQL & ",FamilyHxDetailUpdBy = '"& Cstr(UserRS("UserName"))&" "&Date&"'"
					End If
					

					'Set the Where clause
					strSQL = strSQL & " Where (ReferralID =" & Request.QueryString("Referral")&") "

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

					'Start building the SQL string to update insurance table
					strSQL = "UPDATE PreTxKPClinical SET "

					'Add the value to the SQL string
					strSQL = strSQL & "LastChange = '"& Cstr(Date) & "'"
					strSQL = strSQL & ", ExhVAccess = '" &Cstr(Request.Form("txtExhVAccess")) & "'"
					strSQL = strSQL & ", ExhPAccess = '" &Cstr(Request.Form("txtExhPAccess")) & "'"
					strSQL = strSQL & ", Blindness = '" &Cstr(Request.Form("txtBlindness")) & "'"
					strSQL = strSQL & ", Amputation = '"& Cstr(Request.Form("txtAmputation"))&"' "
					strSQL = strSQL & ", Gastroparesis = '"& Cstr(Request.Form("txtGastroparesis"))&"' "
					
					

					'Set the Where clause
					strSQL = strSQL & " Where (ReferralID =" & Request.QueryString("Referral")&") "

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
					
					'Add Nutritionist assessment to Regulations screen
					If Len(Request.Form("txtNutritionistAssmtDate"))>0 and Len(Request.Form("cboNutritionistAssmtBy"))>0 Then 
					    strInsert = "INSERT INTO max_adm.Regulations (PatientID, RegulType, RegulDate, DoneBy"
						strValues = "Values (" &CStr(Request.QueryString("ID")) &",'Nutrition Pre-tx Eval','"&Cstr(Request.Form("txtNutritionistAssmtDate"))&"', '"& Cstr(Request.Form("cboNutritionistAssmtBy"))&"'  "

						'Create the command object
						Set objCmd3 = Server.CreateObject("ADODB.Command")

						'Set the command object properties
						Set objCmd3.ActiveConnection = oConn
						objCmd3.CommandText = strInsert &") "& strValues &")"
						objCmd3.CommandType = adCmdText

						'Execute the command
						objCmd3.Execute

						'Close and dereference database objects
						Set objCmd3 = Nothing
					
					End If 
					
					
					If Len(Request.Form("txtMeasureDate"))>0 Then
					            PercentValue = ""
					            If Len(Request.Form("txtWCCm"))>0 Then
					                Set objRS1 =  Server.CreateObject("ADODB.Recordset")
							        objRS1.Open "Select Percentiles from max_adm.WCPercentile Where Age =" &objRS2("PatientAge")&" and Gender ='" &objRS2("Gender")&"' and Startcm <= '" &Request.Form("txtWCCm")&"' and Endcm >= '" &Request.Form("txtWCCm")&"' ", Oconn, 1, 3
                                    
                                    If not objRS1.EOF then
                                        PercentValue = objRS1("Percentiles")
                                    End If
					            
					                objRS1.Close
					                Set objRS1 = Nothing
					            End If 
					            
					           'Set required variables
					            adCmdText = 1

					            'Start building the SQL string
					            strInsert = "Insert into max_adm.BodyMeasure (PatientID "
					            strValues = "Values (" &CStr(Request.QueryString("ID")) &" "

					            'Add the value if present
					            
					            strInsert = strInsert & ", MeasureDate"
					            strValues = strValues &", '"& Cstr(Request.Form("txtMeasureDate")) & "' "
					            
                                If Len(Request.Form("txtHeightCm"))>0 Then
					            strInsert = strInsert & ", Heightcm"
					            strValues = strValues &", "& CDbl(Request.Form("txtHeightCm"))
					            End IF
					            
					            If Len(Request.Form("txtWeightkg"))>0 Then
					            strInsert = strInsert & ", Weightkg"
					            strValues = strValues &", "& CDbl(Request.Form("txtWeightkg"))
					                If Len(Request.Form("txtHeightCm"))>0 Then
					                strInsert = strInsert & ", BMI"
							        strValues = strValues &", "&CDbl(Request.Form("txtWeightKg")/Request.Form("txtHeightCm")/Request.Form("txtHeightCm")*10000)
						            End If
					            End If

                                strInsert = strInsert & ", BMComment"
					            strValues = strValues &", '"& Cstr(newstr(Request.Form("txtBMComment"))) & "' "
					           
					            If Len(Request.Form("txtWCCm"))>0 Then
					            strInsert = strInsert & ", WCcm"
					            strValues = strValues &", "& CDbl(Request.Form("txtWCCm"))
					            
					            strInsert = strInsert & ", WCPercentile"
					            strValues = strValues &", '"& Cstr(PercentValue) & "' "
					            End IF
					            
					            

					            'Create the command object
					            Set objCmd3 = Server.CreateObject("ADODB.Command")

					            'Set the command object properties
					            Set objCmd3.ActiveConnection = oConn
					            objCmd3.CommandText = strInsert &") "& strValues &")"
					            objCmd3.CommandType = adCmdText

					            'Execute the command
					            objCmd3.Execute

					            'Close and dereference database objects
					            Set objCmd3 = Nothing
					End If

				End If


					Set objRS = Server.CreateObject("ADODB.Recordset")
					objRS.Open "Select * from max_adm.qPreTxClinical Where (ReferralID =" & Request.QueryString("Referral")&")", oConn, 1, 3

					%>

					<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td><form action="riskFactors.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
									<input type="hidden" name="Action" value="Update">
							</td>
							<td>Last updated: <%=objRS("LastChange")%></td>
							<td><p>Organ: <font color="Red"><%=objRS("Organ")%></font></p></td>
							<td><p>Requested on: <font color="Red"><%=objRS("ReferralDate")%></font></p></td>
					</tr>
					</table>
					<hr color="#191995">
					<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table2">
						<tr>
							<td width="20%"><p><font face="Arial Black">Body Habitus</font></p></td>
							<td width="10%" bgcolor="#dbdbdb"><font color="Purple">Height:</td>
							<td width="15%"><%=objRS("cmHeight")%>cm.</td>
							<td width="10%" align="right"><%If objRS("ftHeight")>0 Then
										Response.Write objRS("ftHeight")
										Response.Write " ft."
										Else
										Response.Write "&nbsp;"
									End If %></td>
							<td width="15%" align ="left"><%If objRS("inHeight")>0 Then
										Response.Write objRS("inHeight")
										Response.Write " in."
										Else
										Response.Write "&nbsp;"
									End If %></td>

							<td width="30%" >
							<a href="javascript:void(0);"
							Name="BMI window" title="BMI Calculator"
							onClick=window.open("https://www.nhlbi.nih.gov/health/educational/lose_wt/BMI/bmi-m.htm","Ratting","width=1000,height=700,0,status=0,");>BMI Calculator</a></td>
						</tr>
						<tr></tr>
						<tr>
							<td >(Last Entry)</td>
							<td bgcolor="#dbdbdb"><font color="Purple">Weight:</td>
							<td><%=objRS("kgWeight")%>kg.</td>
							
							<td colspan="2" align ="left"><%If objRS("lbsWeight")>0 Then
										Response.Write objRS("lbsWeight")
										Response.Write " lbs."
										Else
										Response.Write "&nbsp;"
									End If %>
									</td>
							<td><%If objRS("BMI")>0 Then
								Response.Write "BMI:"
								Response.Write Round(objRS("BMI"),1)
								End If%></td>
								
						</tr>
						
					</table>
					<br /><br />
					<Table border=1 cellpadding="0" cellspacing="0" width="80%">
						<tr>
									<td width="20%"><font face="Arial Black">Measurements</font></td>
									<td width="15%" bgcolor="#dbdbdb" align="Center">Height</td>
									<td width="15%" bgcolor="#dbdbdb" align="Center">Weight</td>
									<td width="15%" bgcolor="#dbdbdb" align="Center">BMI</td>
									<td width="35%" bgcolor="#dbdbdb" align="Center">Waist Circum.</td>
									<td width="15%" bgcolor="#dbdbdb" align="Center">WC Percentile</td>
									<td width="20%" bgcolor="#dbdbdb" align="Center">Comment</td>

						</tr>
						<tr>
									<td align="right">
									Date<font color="Red">*</font>: <input type=text name=txtMeasureDate onBlur="validate_date(this,'Measure Date')" maxlength=10 size=9 ></td>
									<td ><input type=text name=txtHeightCm  maxlength=7 size=5 >cm</td>
									<td ><input type=text name=txtWeightKg  maxlength=7 size=5 >kg</td>
									<td>&nbsp</td>
									<td ><input type=text name=txtWCCm  maxlength=7 size=5 >cm</td>
									<td>&nbsp</td>
									<td ><input type=text name=txtBMComment maxlength=500 size=20 ></td>
						</tr>

						<%Set objRS1 =  Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * from max_adm.BodyMeasure Where PatientID =" & Request.QueryString("ID")&" Order by MeasureDate DESC", Oconn, 1, 3

						Do While Not objRS1.EOF%>
						<tr>
									<td align="Center"><%=objRS1("MeasureDate")%></td>				
									<td align="Center"><%=objRS1("HeightCm")%><%If Len(objRS1("HeightCm"))>0 then response.write" cm"%>&nbsp</td>
									<td align="Center"><%=objRS1("WeightKg")%><%If Len(objRS1("WeightKg"))>0 then response.write" kg"%>&nbsp</td>
									<td align="Center"><%If objRS1("BMI")>0 Then response.write Round(objRS1("BMI"),1)%>&nbsp</td>
									<td align="Center"><%=objRS1("WCCm")%><%If Len(objRS1("WCCm"))>0 then response.write" cm"%>&nbsp</td>
									<td align="Center"><%=objRS1("WCPercentile")%>&nbsp</td>
                                    <td align="Center"><%=objRS1("BMComment")%>&nbsp</td>
						</tr>
						<%objRS1.MoveNext
							Loop

							'Close and dereference database objects
							objRS1.Close
							Set objRS1 = Nothing	%>
						</table>
						<br />
						
						<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>	<td width="25%" bgcolor="#dbdbdb"><font color="Purple">Nutritionist Assessment:</td>
								
							<%if Len(objRS("NutritionistAssmtBy"))>0 and Len(objRS("NutritionistAssmtDate"))>0 then %>	
								<td  width="35%">Done by: <%=objRS("NutritionistAssmtBy") %></td>
								<td  width="40%">On Date: <%=objRS("NutritionistAssmtDate") %>
								</td>
							<%else %>	
								
								<td  width="35%">
						
								Done by: 
								<select name="cboNutritionistAssmtBy" ID="Select26">
							        <option></option>
							        <%Set objRSNut =  Server.CreateObject("ADODB.Recordset")
							        objRSNut.Open "Select * from Employees where Job='Dietician' and Inactive=0 Order by EmployLName, EmployFName", Oconn, 1, 3
								
							        'Loop through the recordset adding each nutritionist to the combo box
							        Do While Not objRSNut.EOF%>
							        <option ><%=objRSNut("EmployFName")&" "& objRSNut("EmployLName")%></option>
							        <%
							        objRSNut.MoveNext
							        Loop


							        %>
							        </select></td>
								
								<td  width="40%">On Date: <input type=text name=txtNutritionistAssmtDate onBlur="validate_date(this,'Nutritionist Date')" maxlength=10 size=9 >
								</td>
											
												    
							<%end if %>			
						</tr>
					</table>
					<hr>
					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>	<td width="25%" bgcolor="#dbdbdb"><font color="Purple">Medical Condition</td>
								<td  width="75%"><Select name=txtMedCondition >
											<Option <% If objRS("MedCondition")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("MedCondition")="Not Hospitalized" Then Response.Write "Selected"%>>Not Hospitalized
											<Option <% If objRS("MedCondition")="In Intensive Care Unit" Then Response.Write "Selected"%>>In Intensive Care Unit
											<Option <% If objRS("MedCondition")="Hospitalized Not in ICU" Then Response.Write "Selected"%>>Hospitalized Not in ICU
											</Select></td>
						</tr>
					</table>

					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
					<tr></tr>
					<tr><td bgcolor="#dbdbdb" width="65%"><font color="Purple">Functional Status</td>
						<td width="35%"></td>
					</tr>
					</table>

					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
					<tr ></tr>
					<tr>	<td colspan="2"><Select name=txtFunctionStatus >
											<Option <% If objRS("FunctionStatus")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("FunctionStatus")="100%-Normal, no complaints, no evidence of disease" Then Response.Write "Selected"%>>100%-Normal, no complaints, no evidence of disease
											<Option <% If objRS("FunctionStatus")="90%-Able to carry on normal activity: minor symptoms of disease" Then Response.Write "Selected"%>>90%-Able to carry on normal activity: minor symptoms of disease
											<Option <% If objRS("FunctionStatus")="80%-Normal activity with effort: some symptoms of disease" Then Response.Write "Selected"%>>80%-Normal activity with effort: some symptoms of disease
											<Option <% If objRS("FunctionStatus")="70%-Cares for self: unable to carry on normal activity or active work" then response.Write "Selected"%>>70%-Cares for self: unable to carry on normal activity or active work
											<Option <% If objRS("FunctionStatus")="60%-Requires occasional assistance but is able to care for needs" then response.Write "Selected"%>>60%-Requires occasional assistance but is able to care for needs
											<Option <% If objRS("FunctionStatus")="50%-Requires considerable assistance and frequent medical care" then response.Write "Selected"%>>50%-Requires considerable assistance and frequent medical care
											<Option <% If objRS("FunctionStatus")="40%-Disabled: requires special care and assistance" then response.Write "Selected"%>>40%-Disabled: requires special care and assistance
											<Option <% If objRS("FunctionStatus")="30%-Severely disabled: hospitalization is indicated, death not imminent" then response.Write "Selected"%>>30%-Severely disabled: hospitalization is indicated, death not imminent
											<Option <% If objRS("FunctionStatus")="20%-Very sick, hospitalization necessary: active treatment necessary" then response.Write "Selected"%>>20%-Very sick, hospitalization necessary: active treatment necessary
											<Option <% If objRS("FunctionStatus")="10%-Moribund, fatal processes progressing rapidly" then response.Write "Selected"%>>10%-Moribund, fatal processes progressing rapidly
											<Option <% If objRS("FunctionStatus")="Unknown" Then Response.Write "Selected"%>>Unknown
											</Select></td>
					</tr>
					<tr ></tr>
					<tr><td bgcolor="#dbdbdb" width="40%"><font color="Purple">Physical Capacity</td>
						<td width="60%"><Select name=txtPhyCapacity >
											<Option <% If objRS("PhyCapacity")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("PhyCapacity")="No Limitations" Then Response.Write "Selected"%>>No Limitations
											<Option <% If objRS("PhyCapacity")="Limited Mobility" Then Response.Write "Selected"%>>Limited Mobility
											<Option <% If objRS("PhyCapacity")="Wheelchair bound or more limited" Then Response.Write "Selected"%>>Wheelchair bound or more limited
											<Option <% If objRS("PhyCapacity")="Not Applicable (< 1 year old or hospitalized)" Then Response.Write "Selected"%>>Not Applicable (< 1 year old or hospitalized)
											<Option <% If objRS("PhyCapacity")="Unknown" Then Response.Write "Selected"%>>Unknown
											</Select></td>
						</tr>
					
					</table>

					

					<hr>
					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr></tr>
						
						<tr>
							<td width="30%" bgcolor="#dbdbdb"><font color="Purple">Exhausted vascular access</td>
							<td width="70%"><input type=radio name=txtExhVAccess value="Yes" <% If objRS("ExhVAccess")="Yes" Then Response.Write "CHECKED"%>> Yes
								<input type=radio name=txtExhVAccess value="No" <% If objRS("ExhVAccess")="No" Then Response.Write "CHECKED"%>> No
								<input type=radio name=txtExhVAccess value="Unk" <% If objRS("ExhVAccess")="Unk" Then Response.Write "CHECKED"%>> Unk</td>
						</tr>
						<tr></tr>
						<tr>
							<td bgcolor="#dbdbdb"><font color="Purple">Exhausted peritoneal access</td>
							<td ><input type=radio name=txtExhPAccess value="Yes" <% If objRS("ExhPAccess")="Yes" Then Response.Write "CHECKED"%>> Yes
								<input type=radio name=txtExhPAccess value="No" <% If objRS("ExhPAccess")="No" Then Response.Write "CHECKED"%>> No
								<input type=radio name=txtExhPAccess value="Unk" <% If objRS("ExhPAccess")="Unk" Then Response.Write "CHECKED"%>> Unk</td>
						</tr>
						
						<tr></tr>
						<tr>
							<td bgcolor="#dbdbdb">Blindness</td>
							<td ><input type=radio name=txtBlindness value="Yes" <% If objRS("Blindness")="Yes" Then Response.Write "CHECKED"%>> Yes
								<input type=radio name=txtBlindness value="No" <% If objRS("Blindness")="No" Then Response.Write "CHECKED"%>> No
								<input type=radio name=txtBlindness value="Unk" <% If objRS("Blindness")="Unk" Then Response.Write "CHECKED"%>> Unk</td>
						</tr>
							<tr></tr>
						<tr>
							<td  bgcolor="#dbdbdb">Amputation</td>
							<td ><input type=radio name=txtAmputation value="Yes" <% If objRS("Amputation")="Yes" Then Response.Write "CHECKED"%>> Yes
								<input type=radio name=txtAmputation value="No" <% If objRS("Amputation")="No" Then Response.Write "CHECKED"%>> No
								<input type=radio name=txtAmputation value="Unk" <% If objRS("Amputation")="Unk" Then Response.Write "CHECKED"%>> Unk</td>
						</tr>
						<tr></tr>
						<tr>
							<td  bgcolor="#dbdbdb">Gastroparesis</td>
							<td ><input type=radio name=txtGastroparesis value="Yes" <% If objRS("Gastroparesis")="Yes" Then Response.Write "CHECKED"%>> Yes
								<input type=radio name=txtGastroparesis value="No" <% If objRS("Gastroparesis")="No" Then Response.Write "CHECKED"%>> No
								<input type=radio name=txtGastroparesis value="Unk" <% If objRS("Gastroparesis")="Unk" Then Response.Write "CHECKED"%>> Unk</td>
						</tr>
					</table>
					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr></tr>
						<tr>
							<td  bgcolor="#dbdbdb">Other Risk Factors:</td>
							<td  ><textarea rows=3 cols=60 name=txtOtherFactors><%=objRS("OtherFactors")%></textarea></td>
						</tr>
					</table>
					<hr>
					<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table14">
						<tr><td ><p><font face="Arial Black">Family History</font></p></td></tr>
						<tr>
							<td colspan="3"><input type=checkbox name="txtFamilyHx" value=1 <% If objRS("FamilyHx")="Unknown" Then Response.Write "CHECKED"%>>
							Unknown</td>
						</tr>
						<tr>
							<td width="20%" bgcolor="#dbdbdb">Condition</td>
							<td width="20%" bgcolor="#dbdbdb">Yes  No</td>
							<td width="40%" bgcolor="#dbdbdb">Description(include relation)</td>
						</tr>
						
						<tr>
							<td  >Heart problems/murmurs</td>
							<td ><input type=radio name=txtFamilyHeartPb value="Yes" <% If objRS("FamilyHeartPb")="Yes" Then Response.Write "CHECKED"%> ID="Radio54">
								<input type=radio name=txtFamilyHeartPb value="No" <% If objRS("FamilyHeartPb")="No" Then Response.Write "CHECKED"%> ID="Radio55"></td>
							<td><input type=text name=txtFamilyHeartPbDetail  size=40 value="<%=objRS("FamilyHeartPbDetail")%>" ID="Text22"></td>
						</tr>
						<tr>
							<td  >Allergy</td>
							<td ><input type=radio name=txtFamilyAllergy value="Yes" <% If objRS("FamilyAllergy")="Yes" Then Response.Write "CHECKED"%> ID="Radio56">
								<input type=radio name=txtFamilyAllergy value="No" <% If objRS("FamilyAllergy")="No" Then Response.Write "CHECKED"%> ID="Radio57"></td>
							<td><input type=text name=txtFamilyAllergyDetail  size=40 value="<%=objRS("FamilyAllergyDetail")%>" ID="Text23"></td>
						</tr>
						<tr>
							<td  >Diabetes</td>
							<td ><input type=radio name=txtFamilyDiabetes value="Yes" <% If objRS("FamilyDiabetes")="Yes" Then Response.Write "CHECKED"%> ID="Radio58">
								<input type=radio name=txtFamilyDiabetes value="No" <% If objRS("FamilyDiabetes")="No" Then Response.Write "CHECKED"%> ID="Radio59"></td>
							<td><input type=text name=txtFamilyDiabetesDetail  size=40 value="<%=objRS("FamilyDiabetesDetail")%>" ID="Text24"></td>
						</tr>
						<tr>
							<td  >Cancer</td>
							<td ><input type=radio name=txtFamilyCancer value="Yes" <% If objRS("FamilyCancer")="Yes" Then Response.Write "CHECKED"%> ID="Radio60">
								<input type=radio name=txtFamilyCancer value="No" <% If objRS("FamilyCancer")="No" Then Response.Write "CHECKED"%> ID="Radio61"></td>
							<td><input type=text name=txtFamilyCancerDetail  size=40 value="<%=objRS("FamilyCancerDetail")%>" ID="Text25"></td>
						</tr>
						<tr>
							<td  >Bleeding disorders</td>
							<td ><input type=radio name=txtFamilyBleeding value="Yes" <% If objRS("FamilyBleeding")="Yes" Then Response.Write "CHECKED"%> ID="Radio62">
								<input type=radio name=txtFamilyBleeding value="No" <% If objRS("FamilyBleeding")="No" Then Response.Write "CHECKED"%> ID="Radio63"></td>
							<td><input type=text name=txtFamilyBleedingDetail  size=40 value="<%=objRS("FamilyBleedingDetail")%>" ID="Text26"></td>
						</tr>
						<tr>
							<td  >Neurological disorders</td>
							<td ><input type=radio name=txtFamilyNeurological value="Yes" <% If objRS("FamilyNeurological")="Yes" Then Response.Write "CHECKED"%> ID="Radio74">
								<input type=radio name=txtFamilyNeurological value="No" <% If objRS("FamilyNeurological")="No" Then Response.Write "CHECKED"%> ID="Radio75"></td>
							<td><input type=text name=txtFamilyNeurologicalDetail  size=40 value="<%=objRS("FamilyNeurologicalDetail")%>" ID="Text32"></td>
						</tr>
						<tr>
							<td  >Anesthesia problems</td>
							<td ><input type=radio name=txtFamilyAnesthesiaPb value="Yes" <% If objRS("FamilyAnesthesiaPb")="Yes" Then Response.Write "CHECKED"%> ID="Radio64">
								<input type=radio name=txtFamilyAnesthesiaPb value="No" <% If objRS("FamilyAnesthesiaPb")="No" Then Response.Write "CHECKED"%> ID="Radio65"></td>
							<td><input type=text name=txtFamilyAnesthesiaPbDetail  size=40 value="<%=objRS("FamilyAnesthesiaPbDetail")%>" ID="Text27"></td>
						</tr>
						<tr>
							<td  >Liver disease</td>
							<td ><input type=radio name=txtFamilyLiverDz value="Yes" <% If objRS("FamilyLiverDz")="Yes" Then Response.Write "CHECKED"%> ID="Radio66">
								<input type=radio name=txtFamilyLiverDz value="No" <% If objRS("FamilyLiverDz")="No" Then Response.Write "CHECKED"%> ID="Radio67"></td>
							<td><input type=text name=txtFamilyLiverDzDetail  size=40 value="<%=objRS("FamilyLiverDzDetail")%>" ID="Text28"></td>
						</tr>
						<tr>
							<td  >Renal disease</td>
							<td ><input type=radio name=txtFamilyRenalDz value="Yes" <% If objRS("FamilyRenalDz")="Yes" Then Response.Write "CHECKED"%> ID="Radio68">
								<input type=radio name=txtFamilyRenalDz value="No" <% If objRS("FamilyRenalDz")="No" Then Response.Write "CHECKED"%> ID="Radio69"></td>
							<td><input type=text name=txtFamilyRenalDzDetail  size=40 value="<%=objRS("FamilyRenalDzDetail")%>" ID="Text29"></td>
						</tr>
						<tr><td colspan="3">Other Family History:<textarea rows=6 cols=80 style="font:10pt Arial" name=txtFamilyHxDetail ><%=objRS("FamilyHxDetail")%></textarea>
							<input type=hidden name=oldFamilyHxDetail value="<%=objRS("FamilyHxDetail")%>">
							<%If Len(objRS("FamilyHxDetailUpdBy")) > 0 Then Response.Write "<br><font size=1>entered by: "&objRS("FamilyHxDetailUpdBy")%>
							</tr>
					</table>
					<hr>
					<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td>
								<%If FullAccess then%>
								<input type=submit name=btnSubmit value="Save">
								<Input Type="reset" Value="Reset">
								<%end If%>
							</form></td>
						</tr>
					</table>

				<%	'Close and dereference database objects

					objRS.Close
					Set objRS = Nothing
					


' *******************************************************************************************************
' * Step3: Display the Lab data of a selected Donor from scroll bar
' *******************************************************************************************************
			ElseIf objRS2("PatientType")="Donor" Then%>
			<p>Not available for Donors</p>

		<%End If


        UserRS.Close
					Set UserRS=Nothing
		objRS2.Close
		Set objRS2 = Nothing
		Set objParm2 = Nothing
		Set objCmd2 = Nothing

		oConn.Close
		Set oConn = Nothing
			%>
					</p>

					</td>
			</tr>
		</table>
	</body>

</html>

