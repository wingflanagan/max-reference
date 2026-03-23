<%Option Explicit%>
<!!!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0//EN" "http://www.w3.org/TR/REC-html40/strict.dtd">
<html>

	<head>
		<meta http-equiv="content-type" content="text/html;charset=iso-8859-1">
		<meta name="generator" content="Adobe GoLive 4">
		<title>MAX Database</title>
		<link href="../stylesheets/enb.css" rel="styleSheet" type="text/css">
	</head>

	<body bgcolor=white>
		<table border="0" cellpadding="0" cellspacing="0">
			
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


					<%
					Dim oConn
					Dim adCmdStoredProc
					Dim adInteger
					Dim adParamInput
					Dim adCmdText
					Dim objCmd2
					Dim objRS4
					Dim objCmd
					Dim objParm2
					Dim ObjRS2
					Dim objRSNurse
					Dim objParm
					Dim ObjRS
					Dim Counter

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1

					Set objCmd2 = Server.CreateObject("ADODB.command")
					Set objParm2 = Server.CreateObject("ADODB.Parameter")
					Set objRS2 = Server.CreateObject("ADODB.recordset")

					Set objCmd2.ActiveConnection = oConn
					objCmd2.CommandText = "qpagePatientInfo"
					objCmd2.CommandType = adCmdStoredProc

					objParm2.Name = "ID"
					objParm2.Type = adInteger
					objParm2.Direction = adParamInput
					objParm2.Value = Request.QueryString("ID")
					objCmd2.Parameters.Append objParm2

					Set objRS2 = objCmd2.Execute%>
				<tr>
				
				<td valign="top" width="597">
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
					<%

' *******************************************************************************************************
' * Step1: Display reports of a selected Recipient
' *******************************************************************************************************
			If objRS2("PatientType")="Tx Patient" or objRS2("PatientType")="Outside Tx" Then	%>
			<table border=0 cellpadding="0" cellspacing="0" width="100%">
				<tr><form target="report" action="correspondenceCoverSheet.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form5">
							<td colspan="2"><font face="Arial Black">Outside Correspondence Cover Sheet</font></td>
							<td><input type=submit name=btnSubmit value="View" ID="Submit5"></form></td>
						</tr>
				<tr><td colspan="3"><hr color="#191995"></td></tr>	
				<tr><form target="report" action="outsideLabsCoverSheet.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form11">
							<td colspan="2"><font face="Arial Black">Outside Labs/Pathology Cover Sheet</font></td>
							<td><input type=submit name=btnSubmit value="View" ID="Submit12"></form></td>
						</tr>
				<tr><td colspan="3"><hr color="#191995"></td></tr>		
				<tr><form target="report" action="LetterVisitMedicaid.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form6">
							<td colspan="2"><font face="Arial Black">Visit Necessity-Medicaid Letter</font></td>
							<td><input type=submit name=btnSubmit value="View" ID="Submit6"></form></td>
						</tr>	
				<tr><td colspan="3"><hr color="#191995"></td></tr>		
				
				<tr><form target="report" action="ListPreKPSchedulePt.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form14">
							<td colspan="2"><font face="Arial Black">Pre-Tx KP Weekly Schedule</font>
								between: date <input type=text name=txtStart size=8 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text16">
							and date <input type=text name=txtEnd size=8 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text17"></td>
							<td><input type=submit name=btnSubmit value="View" ID="Submit19"></form></td>
						</tr>
						
				
				<tr><td colspan="3"><hr color="#191995"></td></tr>
				<tr><form target="report" action="letterFaxMoorman.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
							<td><font face="Arial Black">Fax to Dr. Moorman</font></td>
							<td> Pages:<input type=text name="txtPages"  size=5 ></td>
							<td></td>
						</tr>	
						<tr><td colspan ="2"><br />Comment:<input type=text name="txtText" size=70>   </td>
						<td><input type=submit name=btnSubmit value="View" ID="Submit13"></td>
						</tr>
						<tr valign=top><td colspan="3" align="right">
									<input type=submit name=btnSubmit value="View and Add Communication" >
					            </form>
					    </td></tr>		
			    <tr><td colspan="3"><hr color="#191995"></td></tr>
				<tr><form target="report" action="letterFaxUWLab.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
							<td><font face="Arial Black">Fax to UWMC Outpatient Lab</font></td>
							<td> Pages:<input type=text name="txtPages"  size=5 ></td>
							<td></td>
						</tr>	
						<tr><td colspan ="2"><br />Comment:<input type=text name="txtText" size=70>   </td>
						<td><input type=submit name=btnSubmit value="View" ID="Submit10"></td>
						</tr>
						<tr valign=top><td colspan="3" align="right">
									<input type=submit name=btnSubmit value="View and Add Communication" >
					            </form>
					    </td></tr>		
			
				<tr><td colspan="3"><hr color="#191995"></td></tr>
				<tr><form target="report" action="letterFaxBloodworks.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
							<td><font face="Arial Black">Fax to Bloodworks Northwest</font></td>
							<td>Referred on:<%Set objRS4 =  Server.CreateObject("ADODB.Recordset")
							objRS4.Open "Select ReferralDate, ReferralID, Organ from Workup where PatientID=" &Request.QueryString("ID")&" ORDER BY ReferralDate", Oconn, 1, 3
								%>
							<select name=txtRefID>
							<option></option>
							<%
							'Loop through the recordset adding each referral date to the combo box
							Do While Not objRS4.EOF%>
							<option value="<%=objRS4("ReferralID")%>" >
							<%=objRS4("ReferralDate")&" for "&objRS4("Organ")%></option>
							<%
							objRS4.MoveNext
							Loop

							'Close and dereference database objects
							objRS4.Close
							Set objRS4 = Nothing

							%>
							</select>
							<br /> Pages:<input type=text name="txtPages"  size=5 ></td>
							<td></td>
						</tr>	
						<tr><td colspan ="2"><br />Comment:<input type=text name="txtText" size=70>   </td>
						<td><input type=submit name=btnSubmit value="View" ID="Submit15"></td>
						</tr>
						<tr valign=top><td colspan="3" align="right">
									<input type=submit name=btnSubmit value="View and Add Communication" >
					            </form>
					    </td></tr>		
				<tr><td colspan="3"><hr color="#191995"></td></tr>
				<tr><form target="report" action="letterFaxBloodworksMonthly.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
							<td><font face="Arial Black">Fax to Bloodworks Northwest for Monthly Samplers</font></td>
							<td>Referred on:<%Set objRS4 =  Server.CreateObject("ADODB.Recordset")
							objRS4.Open "Select ReferralDate, ReferralID, Organ from Workup where PatientID=" &Request.QueryString("ID")&" ORDER BY ReferralDate", Oconn, 1, 3
								%>
							<select name=txtRefID>
							<option></option>
							<%
							'Loop through the recordset adding each referral date to the combo box
							Do While Not objRS4.EOF%>
							<option value="<%=objRS4("ReferralID")%>" >
							<%=objRS4("ReferralDate")&" for "&objRS4("Organ")%></option>
							<%
							objRS4.MoveNext
							Loop

							'Close and dereference database objects
							objRS4.Close
							Set objRS4 = Nothing

							%>
							</select>
							<br /> Pages:<input type=text name="txtPages"  size=5 ></td>
							<td></td>
						</tr>	
						<tr><td colspan ="2"><br />Comment:<input type=text name="txtText" size=70>   </td>
						<td><input type=submit name=btnSubmit value="View" ID="Submit14"></td>
						</tr>
						<tr valign=top><td colspan="3" align="right">
									<input type=submit name=btnSubmit value="View and Add Communication" >
					            </form>
					    </td></tr>			    
				<tr><td colspan="3"><hr color="#191995"></td></tr>
				<tr><form target="report" action="letterFaxDialysis.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
							<td><font face="Arial Black">Fax to Dialysis Center</font></td>
							<td>Referred on:<%Set objRS4 =  Server.CreateObject("ADODB.Recordset")
							objRS4.Open "Select ReferralDate, ReferralID, Organ from Workup where PatientID=" &Request.QueryString("ID")&" ORDER BY ReferralDate", Oconn, 1, 3
								%>
							<select name=txtRefID>
							<option></option>
							<%
							'Loop through the recordset adding each referral date to the combo box
							Do While Not objRS4.EOF%>
							<option value="<%=objRS4("ReferralID")%>" >
							<%=objRS4("ReferralDate")&" for "&objRS4("Organ")%></option>
							<%
							objRS4.MoveNext
							Loop

							'Close and dereference database objects
							objRS4.Close
							Set objRS4 = Nothing

							%>
							</select>
							<br /> Pages:<input type=text name="txtPages"  size=5 ></td>
							<td></td>
						</tr>	
						<tr><td><input type=checkbox name="txtOrder" value=1 >Include Pre-Tx Monthly Lab Orders form </td>
						<td>Ordering MD:<%Set objRS4 =  Server.CreateObject("ADODB.Recordset")
							objRS4.Open "Select * from Attendings where Inactive=0 ORDER BY Name", Oconn, 1, 3
								%>
							<select name=txtMDUpin ID="Select12">
							<option></option>
							<%
							'Loop through the recordset adding each referral date to the combo box
							Do While Not objRS4.EOF%>
							<option value="<%=objRS4("UPIN")%>" >
							<%=objRS4("Name")%></option>
							<%
							objRS4.MoveNext
							Loop

							'Close and dereference database objects
							objRS4.Close
							Set objRS4 = Nothing

							%>
							</select>
						      </td>
						<tr><td colspan ="2">   <br />Comment:<input type=text name="txtText" size=70>   </td> 
						<td><input type=submit name=btnSubmit value="View" ID="Submit11"></td>
						</tr>
						<tr valign=top><td colspan="3" align="right">
									<input type=submit name=btnSubmit value="View and Add Communication" >
					            </form>
					    </td></tr>		
				<tr><td colspan="3"><hr color="#191995"></td></tr>			
				<tr><form target="report" action="letterLocalLab.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form4">
							<td ><font face="Arial Black">Fax to Local Lab</font>
							<br /><input type=radio name="txtLaboratory" value=1 CHECKED>1. <%=objRS2("Laboratory") %>
							<br /><input type=radio name="txtLaboratory" value=2 >2. <%=objRS2("Laboratory2") %>
							</td>
							<td>Referred on:<%Set objRS4 =  Server.CreateObject("ADODB.Recordset")
							objRS4.Open "Select ReferralDate, ReferralID, NephrologyOnly, Organ from Workup where PatientID=" &Request.QueryString("ID")&" ORDER BY ReferralDate", Oconn, 1, 3
								%>
							<select name=txtRefID ID="Select4">
							<option></option>
							<%
							'Loop through the recordset adding each referral date to the combo box
							Do While Not objRS4.EOF%>
							<option value="<%=objRS4("ReferralID")%>" >
							<%=objRS4("ReferralDate")&" for "&objRS4("Organ")%><%if objRS4("NephrologyOnly") then response.write "/Gen. Neph."  %></option>
							<%
							objRS4.MoveNext
							Loop

							'Close and dereference database objects
							objRS4.Close
							Set objRS4 = Nothing

							%>
							</select>
							 <br />Pages:<input type=text name="txtPages"  size=5 >
							</td>
							 <td></td>
							 </tr>
							 <tr><td><input type=checkbox name="txtOrder" value=1 >Include Pre-Tx Monthly Lab Orders form </td>
						<td>Ordering MD:<%Set objRS4 =  Server.CreateObject("ADODB.Recordset")
							objRS4.Open "Select * from Attendings where Inactive=0 ORDER BY Name", Oconn, 1, 3
								%>
							<select name=txtMDUpin ID="Select13">
							<option></option>
							<%
							'Loop through the recordset adding each referral date to the combo box
							Do While Not objRS4.EOF%>
							<option value="<%=objRS4("UPIN")%>" >
							<%=objRS4("Name")%></option>
							<%
							objRS4.MoveNext
							Loop

							'Close and dereference database objects
							objRS4.Close
							Set objRS4 = Nothing

							%>
							</select>
						      </td>
							 <tr>
							 <td colspan="2">
							<br /><input type=radio name="txtLabs" value=1 CHECKED>Perform attached labs
							<br /><input type=radio name="txtLabs" value=2 >Fax last 3 labs
							<br /><input type=radio name="txtLabs" value=3 >Fax remaining labs from<input type=text name="txtLabDate"  size=5 >
							<br /><input type=text name="txtText" size=70>   
							<br /><input type=radio name="txtOption" value=1 >Please discard any other lab slips that this patient may already have in Blood Draw.
							</td>
							<td><input type=submit name=btnSubmit value="View" ID="Submit4"></td>
						</tr>
						<tr valign=top><td colspan="3" align="right">
									<input type=submit name=btnSubmit value="View and Add Communication" >
					            </form>
					    </td></tr>
				<tr><td colspan="3"><hr color="#191995"></td></tr>		
				<tr><form target="report" action="letterLocalPharm.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form7">
							<td><font face="Arial Black">Fax to Local Pharmacy</font>
							<br /><input type=radio name="txtPharmacy" value=1 CHECKED>1. <%=objRS2("Pharmacy") %>
							<br /><input type=radio name="txtPharmacy" value=2 >2. <%=objRS2("Pharmacy2") %>
							</td>
							<td>Referred on:<%Set objRS4 =  Server.CreateObject("ADODB.Recordset")
							objRS4.Open "Select ReferralDate, ReferralID,NephrologyOnly,  Organ from Workup where PatientID=" &Request.QueryString("ID")&" ORDER BY ReferralDate", Oconn, 1, 3
								%>
							<select name=txtRefID ID="Select5">
							<option></option>
							<%
							'Loop through the recordset adding each referral date to the combo box
							Do While Not objRS4.EOF%>
							<option value="<%=objRS4("ReferralID")%>" >
							<%=objRS4("ReferralDate")&" for "&objRS4("Organ")%><%if objRS4("NephrologyOnly") then response.write "/Gen. Neph."  %></option>
							<%
							objRS4.MoveNext
							Loop

							'Close and dereference database objects
							objRS4.Close
							Set objRS4 = Nothing

							%>
							</select>
							<br /> Pages:<input type=text name="txtPages"  size=5 >
							<br />
							Ordering MD:<%Set objRS4 =  Server.CreateObject("ADODB.Recordset")
							objRS4.Open "Select * from Attendings where Inactive=0 ORDER BY Name", Oconn, 1, 3
								%>
							<select name=txtMDUpin ID="Select6">
							<option></option>
							<%
							'Loop through the recordset adding each referral date to the combo box
							Do While Not objRS4.EOF%>
							<option value="<%=objRS4("UPIN")%>" >
							<%=objRS4("Name")%></option>
							<%
							objRS4.MoveNext
							Loop

							'Close and dereference database objects
							objRS4.Close
							Set objRS4 = Nothing

							%>
							</select></td>
							<td></td>
						</tr>		
						<tr><td colspan ="2"><br />Comment:<input type=text name="txtText" size=70>   </td>
						<td><input type=submit name=btnSubmit value="View" ID="Submit9"></td>
						</tr>
						<tr valign=top><td colspan="3" align="right">
									<input type=submit name=btnSubmit value="View and Add Communication" >
					            </form>
					    </td></tr>	
						
						<tr><td colspan="3"><hr color="#191995"></td></tr>
						<tr><form target="report" action="letterLocalMedFacility.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form12">
							<td><font face="Arial Black">Fax to Medical Supply Facility</font>
							<br /><input type=radio name="txtMedFacility" value=1 CHECKED>1. <%=objRS2("MedFacility") %>
							<br /><input type=radio name="txtMedFacility" value=2 >2. <%=objRS2("MedFacility2") %>
							
							</td>
							<td>Referred on:<%Set objRS4 =  Server.CreateObject("ADODB.Recordset")
							objRS4.Open "Select ReferralDate, ReferralID,NephrologyOnly,  Organ from Workup where PatientID=" &Request.QueryString("ID")&" ORDER BY ReferralDate", Oconn, 1, 3
								%>
							<select name=txtRefID ID="Select10">
							<option></option>
							<%
							'Loop through the recordset adding each referral date to the combo box
							Do While Not objRS4.EOF%>
							<option value="<%=objRS4("ReferralID")%>" >
							<%=objRS4("ReferralDate")&" for "&objRS4("Organ")%><%if objRS4("NephrologyOnly") then response.write "/Gen. Neph."  %></option>
							<%
							objRS4.MoveNext
							Loop

							'Close and dereference database objects
							objRS4.Close
							Set objRS4 = Nothing

							%>
							</select>
							<br /> Pages:<input type=text name="txtPages"  size=5 >
							<br />
							Ordering MD:<%Set objRS4 =  Server.CreateObject("ADODB.Recordset")
							objRS4.Open "Select * from Attendings where Inactive=0 ORDER BY Name", Oconn, 1, 3
								%>
							<select name=txtMDUpin ID="Select11">
							<option></option>
							<%
							'Loop through the recordset adding each referral date to the combo box
							Do While Not objRS4.EOF%>
							<option value="<%=objRS4("UPIN")%>" >
							<%=objRS4("Name")%></option>
							<%
							objRS4.MoveNext
							Loop

							'Close and dereference database objects
							objRS4.Close
							Set objRS4 = Nothing

							%>
							</select></td>
							<td></td>
						</tr>		
						
						
						
						<tr><td colspan ="2"><br />Comment:<input type=text name="txtText" size=70>   </td>
						<td><input type=submit name=btnSubmit value="View" ID="Submit17"></td>
						</tr>
						<tr valign=top><td colspan="3" align="right">
								<input type=submit name=btnSubmit value="View and Add Communication" >
					            </form>
					    </td></tr>	
						
						<tr><td colspan="3"><hr color="#191995"></td></tr>
						<tr><form target="report" action="letterCareDx.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form9">
							<td ><font face="Arial Black">Fax to CareDx for Allosure</font>	
							<br /><input type=radio name="txtLabs" value=1 CHECKED>Labs at UW on <input type=text name="txtLabDate1"  size=8 >
							<br /><input type=radio name="txtLabs" value=2 >Labs at <input type=text name="txtLabPlace" size=30> on <input type=text name="txtLabDate2"  size=8 >
							<br /><input type=radio name="txtLabs" value=3 >Unknown laboratory on <input type=text name="txtLabDate3"  size=8 >
							</td>
							<td>Referred on:<%Set objRS4 =  Server.CreateObject("ADODB.Recordset")
							objRS4.Open "Select ReferralDate, ReferralID,NephrologyOnly,  Organ from Workup where PatientID=" &Request.QueryString("ID")&" ORDER BY ReferralDate", Oconn, 1, 3
								%>
							<select name=txtRefID ID="Select8">
							<option></option>
							<%
							'Loop through the recordset adding each referral date to the combo box
							Do While Not objRS4.EOF%>
							<option value="<%=objRS4("ReferralID")%>" >
							<%=objRS4("ReferralDate")&" for "&objRS4("Organ")%><%if objRS4("NephrologyOnly") then response.write "/Gen. Neph."  %></option>
							<%
							objRS4.MoveNext
							Loop

							'Close and dereference database objects
							objRS4.Close
							Set objRS4 = Nothing

							%>
							</select>
							<br /> Pages:<input type=text name="txtPages"  size=5 >
							<br />
							Ordering MD:<%Set objRS4 =  Server.CreateObject("ADODB.Recordset")
							objRS4.Open "Select * from Attendings where Inactive=0 ORDER BY Name", Oconn, 1, 3
								%>
							<select name=txtMDUpin ID="Select9">
							<option></option>
							<%
							'Loop through the recordset adding each referral date to the combo box
							Do While Not objRS4.EOF%>
							<option value="<%=objRS4("UPIN")%>" >
							<%=objRS4("Name")%></option>
							<%
							objRS4.MoveNext
							Loop

							'Close and dereference database objects
							objRS4.Close
							Set objRS4 = Nothing

							%>
							</select></td>
							
						</tr>		
						<tr>
							 <td colspan="2">
							<br /><input type=checkbox name="txtKit" value=1 >Mail draw kit to patient
							<br />Comment:<input type=text name="txtText" size=70>
							</td>
							<td ><input type=submit name=btnSubmit value="View" ID="Submit18"></td>
						</tr>					
						
						<tr valign=top><td colspan="3" align="right">
								<input type=submit name=btnSubmit value="View and Add Communication" >
					            </form>
					    </td></tr>	
				<tr><td colspan="3"><hr color="#191995"></td></tr>
						<tr><form target="report" action="letterNatera.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form13">
							<td ><font face="Arial Black">Fax to Natera for Prospera</font>	
							<br /><input type=radio name="txtLabs" value=1 CHECKED>Labs at UW on <input type=text name="txtLabDate1"  size=8 >
							<br /><input type=radio name="txtLabs" value=2 >Labs at <input type=text name="txtLabPlace" size=30> on <input type=text name="txtLabDate2"  size=8 >
							<br /><input type=radio name="txtLabs" value=3 >Unknown laboratory on <input type=text name="txtLabDate3"  size=8 >
							</td>
							<td>Referred on:<%Set objRS4 =  Server.CreateObject("ADODB.Recordset")
							objRS4.Open "Select ReferralDate, ReferralID,NephrologyOnly,  Organ from Workup where PatientID=" &Request.QueryString("ID")&" ORDER BY ReferralDate", Oconn, 1, 3
								%>
							<select name=txtRefID ID="Select7">
							<option></option>
							<%
							'Loop through the recordset adding each referral date to the combo box
							Do While Not objRS4.EOF%>
							<option value="<%=objRS4("ReferralID")%>" >
							<%=objRS4("ReferralDate")&" for "&objRS4("Organ")%><%if objRS4("NephrologyOnly") then response.write "/Gen. Neph."  %></option>
							<%
							objRS4.MoveNext
							Loop

							'Close and dereference database objects
							objRS4.Close
							Set objRS4 = Nothing

							%>
							</select>
							<br /> Pages:<input type=text name="txtPages"  size=5 >
							<br />
							Ordering MD:<%Set objRS4 =  Server.CreateObject("ADODB.Recordset")
							objRS4.Open "Select * from Attendings where Inactive=0 ORDER BY Name", Oconn, 1, 3
								%>
							<select name=txtMDUpin ID="Select14">
							<option></option>
							<%
							'Loop through the recordset adding each referral date to the combo box
							Do While Not objRS4.EOF%>
							<option value="<%=objRS4("UPIN")%>" >
							<%=objRS4("Name")%></option>
							<%
							objRS4.MoveNext
							Loop

							'Close and dereference database objects
							objRS4.Close
							Set objRS4 = Nothing

							%>
							</select></td>
							
						</tr>	
						<tr>
							 <td colspan="2">
							<br /><input type=checkbox name="txtKit" value=1 >Mail draw kit to patient
							<br />Comment:<input type=text name="txtText" size=70>
							</td>
							<td ><input type=submit name=btnSubmit value="View" ID="Submit22"></td>
						</tr>					
						
						<tr valign=top><td colspan="3" align="right">
								<input type=submit name=btnSubmit value="View and Add Communication" >
					            </form>
					    </td></tr>			
						<tr><td colspan="3"><hr color="#191995"></td></tr>
						<tr><form target="report" action="letterTrugraf.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form15">
							<td ><font face="Arial Black">Fax to Transplant Genomics Eurofins for Trugraf</font>	
							<br /><input type=radio name="txtLabs" value=1 CHECKED>Labs at UW on <input type=text name="txtLabDate1"  size=8 >
							<br /><input type=radio name="txtLabs" value=2 >Labs at <input type=text name="txtLabPlace" size=30> on <input type=text name="txtLabDate2"  size=8 >
							<br /><input type=radio name="txtLabs" value=3 >Unknown laboratory on <input type=text name="txtLabDate3"  size=8 >
							</td>
							<td>Referred on:<%Set objRS4 =  Server.CreateObject("ADODB.Recordset")
							objRS4.Open "Select ReferralDate, ReferralID,NephrologyOnly,  Organ from Workup where PatientID=" &Request.QueryString("ID")&" ORDER BY ReferralDate", Oconn, 1, 3
								%>
							<select name=txtRefID ID="Select15">
							<option></option>
							<%
							'Loop through the recordset adding each referral date to the combo box
							Do While Not objRS4.EOF%>
							<option value="<%=objRS4("ReferralID")%>" >
							<%=objRS4("ReferralDate")&" for "&objRS4("Organ")%><%if objRS4("NephrologyOnly") then response.write "/Gen. Neph."  %></option>
							<%
							objRS4.MoveNext
							Loop

							'Close and dereference database objects
							objRS4.Close
							Set objRS4 = Nothing

							%>
							</select>
							<br /> Pages:<input type=text name="txtPages"  size=5 >
							<br />
							Ordering MD:<%Set objRS4 =  Server.CreateObject("ADODB.Recordset")
							objRS4.Open "Select * from Attendings where Inactive=0 ORDER BY Name", Oconn, 1, 3
								%>
							<select name=txtMDUpin ID="Select16">
							<option></option>
							<%
							'Loop through the recordset adding each referral date to the combo box
							Do While Not objRS4.EOF%>
							<option value="<%=objRS4("UPIN")%>" >
							<%=objRS4("Name")%></option>
							<%
							objRS4.MoveNext
							Loop

							'Close and dereference database objects
							objRS4.Close
							Set objRS4 = Nothing

							%>
							</select></td>
							
						</tr>
						<tr>
							 <td colspan="2">
							<br /><input type=checkbox name="txtKit" value=1 >Mail draw kit to patient
							<br />Comment:<input type=text name="txtText" size=70>
							</td>
							<td ><input type=submit name=btnSubmit value="View" ID="Submit21"></td>
						</tr>					
						
						<tr valign=top><td colspan="3" align="right">
								<input type=submit name=btnSubmit value="View and Add Communication" >
					            </form>
					    </td></tr>				
						<tr><td colspan="3"><hr color="#191995"></td></tr>
						<tr><form target="report" action="letterTRAC.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form16">
							<td ><font face="Arial Black">Fax to Transplant Genomics Eurofins for TRAC</font>	
							<br /><input type=radio name="txtLabs" value=1 CHECKED>Labs at UW on <input type=text name="txtLabDate1"  size=8 >
							<br /><input type=radio name="txtLabs" value=2 >Labs at <input type=text name="txtLabPlace" size=30> on <input type=text name="txtLabDate2"  size=8 >
							<br /><input type=radio name="txtLabs" value=3 >Unknown laboratory on <input type=text name="txtLabDate3"  size=8 >
							</td>
							<td>Referred on:<%Set objRS4 =  Server.CreateObject("ADODB.Recordset")
							objRS4.Open "Select ReferralDate, ReferralID,NephrologyOnly,  Organ from Workup where PatientID=" &Request.QueryString("ID")&" ORDER BY ReferralDate", Oconn, 1, 3
								%>
							<select name=txtRefID ID="Select17">
							<option></option>
							<%
							'Loop through the recordset adding each referral date to the combo box
							Do While Not objRS4.EOF%>
							<option value="<%=objRS4("ReferralID")%>" >
							<%=objRS4("ReferralDate")&" for "&objRS4("Organ")%><%if objRS4("NephrologyOnly") then response.write "/Gen. Neph."  %></option>
							<%
							objRS4.MoveNext
							Loop

							'Close and dereference database objects
							objRS4.Close
							Set objRS4 = Nothing

							%>
							</select>
							<br /> Pages:<input type=text name="txtPages"  size=5 >
							<br />
							Ordering MD:<%Set objRS4 =  Server.CreateObject("ADODB.Recordset")
							objRS4.Open "Select * from Attendings where Inactive=0 ORDER BY Name", Oconn, 1, 3
								%>
							<select name=txtMDUpin ID="Select18">
							<option></option>
							<%
							'Loop through the recordset adding each referral date to the combo box
							Do While Not objRS4.EOF%>
							<option value="<%=objRS4("UPIN")%>" >
							<%=objRS4("Name")%></option>
							<%
							objRS4.MoveNext
							Loop

							'Close and dereference database objects
							objRS4.Close
							Set objRS4 = Nothing

							%>
							</select></td>
							
						</tr>		
						<tr>
							 <td colspan="2">
							<br /><input type=checkbox name="txtKit" value=1 >Mail draw kit to patient
							<br />Comment:<input type=text name="txtText" size=70>
							</td>
							<td ><input type=submit name=btnSubmit value="View" ID="Submit20"></td>
						</tr>					
						
						<tr valign=top><td colspan="3" align="right">
								<input type=submit name=btnSubmit value="View and Add Communication" >
					            </form>
					    </td></tr>		    
					    
				<tr><td colspan="3"><hr color="#191995"></td></tr>
				<tr><form target="report" action="letterFaxRadiology.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
							<td><font face="Arial Black">Fax to Local Radiology</font>
							<br />Radiology center:<input type=text name="txtRadiology" size=25>
							<br />Phone:<input type=text name="txtPhone" size=10>
							<br />Fax:<input type=text name="txtFax" size=10></td>
							<td align="right"> Pages:<input type=text name="txtPages"  size=5 ></td>
							<td></td>
						</tr>	
						<tr><td colspan ="2"><br />Comment:<input type=text name="txtText" size=70>   </td>
						<td><input type=submit name=btnSubmit value="View" ID="Submit16"></td>
						</tr>
						<tr valign=top><td colspan="3" align="right">
									<input type=submit name=btnSubmit value="View and Add Communication" >
					            </form>
					    </td></tr>		    
					    
				<tr><td colspan="3"><hr color="#191995"></td></tr>
				<tr><form target="report" action="letterFerry.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
							<td><font face="Arial Black">Ferry Priority</font></td>
							<td>Referred on:<%Set objRS4 =  Server.CreateObject("ADODB.Recordset")
							objRS4.Open "Select ReferralDate, ReferralID, Organ from Workup where PatientID=" &Request.QueryString("ID")&" ORDER BY ReferralDate", Oconn, 1, 3
								%>
							<select name=txtRefID>
							<option></option>
							<%
							'Loop through the recordset adding each referral date to the combo box
							Do While Not objRS4.EOF%>
							<option value="<%=objRS4("ReferralID")%>" >
							<%=objRS4("ReferralDate")&" for "&objRS4("Organ")%></option>
							<%
							objRS4.MoveNext
							Loop

							'Close and dereference database objects
							objRS4.Close
							Set objRS4 = Nothing

							%>
							</select></td>
							<td><input type=submit name=btnSubmit value="View"></form></td>
						</tr>
				<tr><td colspan="3"><hr color="#191995"></td></tr>		
				
						<tr><form target="report" action="letterRxMedicare.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
						<td><font face="Arial Black">Post Transplant Patient Medicare Pharmacy Letter</font></td>
							<td>Transplanted on:
							<%Set objRS4 =  Server.CreateObject("ADODB.Recordset")
							objRS4.Open "Select TxDate, TxID, KidneyType, LiverType, PancreasType from Transplants where PatientID=" &Request.QueryString("ID")&" ORDER BY TxDate", Oconn, 1, 3
								%>
							<select name=txtTxID>
							<option></option>
							<%
							'Loop through the recordset adding each tx date to the combo box
							Do While Not objRS4.EOF%>
							<option value="<%=objRS4("TxID")%>" >
							<%=objRS4("TxDate")&" for "%>
							<%If Len(objRS4("LiverType")) then response.write"L "%>
							<%If Len(objRS4("KidneyType")) then response.write"K "%>
							<%If Len(objRS4("PancreasType")) then response.write "P "%>
							tx</option>
							<%
							objRS4.MoveNext
							Loop

							'Close and dereference database objects
							objRS4.Close
							Set objRS4 = Nothing

							%>
							</select></td>
							<td><input type=submit name=btnSubmit value="View"></form></td>
						</tr>
						
						
				
						<tr><form target="report" action="letterRxMedicareOutsideTx.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
						<td><font face="Arial Black">Post Outside Transplant Medicare Pharmacy Letter</font></td>
							<td>Transplanted on:
							<%Set objRS4 =  Server.CreateObject("ADODB.Recordset")
							objRS4.Open "Select * from PreviousTX where PatientID=" &Request.QueryString("ID")&" ORDER BY TxDate", Oconn, 1, 3
								%>
							<select name=txtTxID>
							<option></option>
							<%
							'Loop through the recordset adding each tx date to the combo box
							Do While Not objRS4.EOF%>
							<option value="<%=objRS4("TxID")%>" >
							<%=objRS4("TxDate")&" for "&objRS4("Organ")%>
							tx</option>
							<%
							objRS4.MoveNext
							Loop

							'Close and dereference database objects
							objRS4.Close
							Set objRS4 = Nothing

							%>
							</select></td>
							<td><input type=submit name=btnSubmit value="View"></form></td>
						</tr>


			</table>
<%' *******************************************************************************************************
' * Step1: Display reports of a selected Hepatology or Nephrology
' *******************************************************************************************************
			
			ElseIf objRS2("PatientType")="Hepatology" or objRS2("PatientType")="General Nephrology"  Then	%>
			<table border=0 cellpadding="0" cellspacing="0" width="100%">
				<tr><form target="report" action="correspondenceCoverSheet.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form10">
							<td colspan="2"><font face="Arial Black">Outside Correspondence Cover Sheet</font></td>
							<td><input type=submit name=btnSubmit value="View" ID="Submit7"></form></td>
						</tr>
				<tr><td colspan="3"><hr color="#191995"></td></tr>	
			</table>	
<%' *******************************************************************************************************
' * Step1: Display reports of a selected Donor
' *******************************************************************************************************
			ElseIf objRS2("PatientType")="Donor" Then	%>
			<table border=0 cellpadding="0" cellspacing="0" width="100%">
			    <tr><form target="report" action="correspondenceCoverSheet.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form8">
							<td colspan="2"><font face="Arial Black">Outside Correspondence Cover Sheet</font></td>
							<td><input type=submit name=btnSubmit value="View" ID="Submit8"></form></td>
						</tr>
			
				<tr bgcolor="#dbdbdb"><form target="report" action="memoReg.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
						<td><font face="Arial Black">Patient Registration Memo</font></td>
							<td>Referred on:<%Set objRS4 =  Server.CreateObject("ADODB.Recordset")
							objRS4.Open "Select ReferralDate, ReferralID, Organ from Workup where PatientID=" &Request.QueryString("ID")&" ORDER BY ReferralDate", Oconn, 1, 3
								%>
							<select name=txtRefID>
							<option></option>
							<%
							'Loop through the recordset adding each referral date to the combo box
							Do While Not objRS4.EOF%>
							<option value="<%=objRS4("ReferralID")%>" >
							<%=objRS4("ReferralDate")&" for "&objRS4("Organ")%></option>
							<%
							objRS4.MoveNext
							Loop

							'Close and dereference database objects
							objRS4.Close
							Set objRS4 = Nothing

							%>
							</select></td>
							<td><input type=submit name=btnSubmit value="View"></form></td>
						</tr>
						<tr><form target="report" action="memoRegChildren.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form1">
						<td><font face="Arial Black">Patient Registration Memo for Children's</font></td>
							<td>Referred on:<%Set objRS4 =  Server.CreateObject("ADODB.Recordset")
							objRS4.Open "Select ReferralDate, ReferralID, Organ from Workup where PatientID=" &Request.QueryString("ID")&" ORDER BY ReferralDate", Oconn, 1, 3
								%>
							<select name=txtRefID ID="Select1">
							<option></option>
							<%
							'Loop through the recordset adding each referral date to the combo box
							Do While Not objRS4.EOF%>
							<option value="<%=objRS4("ReferralID")%>" >
							<%=objRS4("ReferralDate")&" for "&objRS4("Organ")%></option>
							<%
							objRS4.MoveNext
							Loop

							'Close and dereference database objects
							objRS4.Close
							Set objRS4 = Nothing

							%>
							</select></td>
							<td><input type=submit name=btnSubmit value="View" ID="Submit1"></form></td>
						</tr>
						<tr bgcolor="#dbdbdb"><form target="report" action="outsideBill.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form2">
						<td><font face="Arial Black">Outside Test Billing</font></td>
							<td>For test: <input type=text name="txttest" size=20 maxlength=30 ID="Text1">
							<br>Referred on:<%Set objRS4 =  Server.CreateObject("ADODB.Recordset")
							objRS4.Open "Select ReferralDate, ReferralID, Organ from Workup where PatientID=" &Request.QueryString("ID")&" ORDER BY ReferralDate", Oconn, 1, 3
								%>
							<select name=txtRefID ID="Select2">
							<option></option>
							<%
							'Loop through the recordset adding each referral date to the combo box
							Do While Not objRS4.EOF%>
							<option value="<%=objRS4("ReferralID")%>" >
							<%=objRS4("ReferralDate")&" for "&objRS4("Organ")%></option>
							<%
							objRS4.MoveNext
							Loop

							'Close and dereference database objects
							objRS4.Close
							Set objRS4 = Nothing

							%>
							</select>
							<br />Attending: 
							<select name=txtAttending >
							<option value="Dr. Ramasamy Bakthavatsalam, NPI#1609951433">Baktha
							<option value="Dr. Christopher Johnson, NPI#1407086283">Johnson
							<option value="Dr. Nicolae Leca, NPI#1407931215">Leca
							<option value="Dr. Steve Rayhill, NPI#1063420586">Rayhill
							</select>
							<br />Dated: <input type=text  onBlur="validate_date(this,'Dated')" name="txtLetterDate" size=10> 
							</td>
							<td><input type=submit name=btnSubmit value="View" ID="Submit2"></form></td>
						</tr>
						<tr><form target="report" action="outsideBillChildren.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form3">
						<td><font face="Arial Black">Outside Test Billing for Children's</font></td>
							<td>Lab name: <input type=text name="txtLab" size=20 maxlength=30 ID="Text2">
							<br>Referred on:<%Set objRS4 =  Server.CreateObject("ADODB.Recordset")
							objRS4.Open "Select ReferralDate, ReferralID, Organ from Workup where PatientID=" &Request.QueryString("ID")&" ORDER BY ReferralDate", Oconn, 1, 3
								%>
							<select name=txtRefID ID="Select3">
							<option></option>
							<%
							'Loop through the recordset adding each referral date to the combo box
							Do While Not objRS4.EOF%>
							<option value="<%=objRS4("ReferralID")%>" >
							<%=objRS4("ReferralDate")&" for "&objRS4("Organ")%></option>
							<%
							objRS4.MoveNext
							Loop

							'Close and dereference database objects
							objRS4.Close
							Set objRS4 = Nothing

							%>
							</select>
							
							</td>
							<td><input type=submit name=btnSubmit value="View" ID="Submit3"></form></td>
						</tr>
			</table>
		<%End If
					objRS2.Close
					Set objRS2 = Nothing
					Set objParm2 = Nothing
					Set objCmd2 = Nothing

					oConn.Close
					Set oConn = Nothing%>
					</td>
			</tr>
		</table>
	</body>

</html>

