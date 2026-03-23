<%Option Explicit%>
<!!!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0//EN" "http://www.w3.org/TR/REC-html40/strict.dtd">
<html>

	<head>
		<meta http-equiv="content-type" content="text/html;charset=iso-8859-1">
		<meta name="generator" content="Adobe GoLive 4">
		<title>MAX Database</title>
		<link href="../stylesheets/enb.css" rel="styleSheet" type="text/css">
		
<style type="text/css">

input.checkbox  {
	width : 0.8em;
	height :0.8em;
	padding: 0px;
	margin: 0px;
	}

</style>
		
		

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

<SCRIPT LANGUAGE="JavaScript">
function getDonorID(){
var donorId = document.getElementById('txt_donorID').value;
document.getElementById('txt2_donorID').value = donorId;
}
function getSurgeonName(){
var surgeon = document.getElementById('txt_surgeon').value;
document.getElementById('txt2_surgeon').value = surgeon;
}
function getDonorABO(){
var donor = document.getElementById('txt_donorABO').value;
document.getElementById('txt2_donorABO').value = donor;
}
function getRecABO(){
var recip = document.getElementById('txt_recABO').value;
document.getElementById('txt2_recABO').value = recip;
}
function getCompatible(){
var compat = document.getElementById('ckd_compatible').checked;
document.getElementById('ckd2_compatible').checked = compat;
}
function getInCompatible(){
var incompat = document.getElementById('ckd_incompatible').checked;
document.getElementById('ckd2_incompatible').checked = incompat;
}

</SCRIPT>

	</head>

	<body bgcolor=white>
		
					<p>
					<%
					'Declare variables needed
					Dim strInsert
					Dim objRS
					Dim objRS1
					Dim objRS3
					Dim strSQL5
					Dim objRS2
					Dim objCmd3
					Dim objCmd2
					Dim strSQL3
					Dim objCmd1
					Dim objCmd
					Dim oConn
					Dim objRS4
					Dim objRS5
					Dim oRSA
					Dim hmcDate
					Dim hmcResult
					Dim extDate
					Dim extResult
					Dim uwDate
					Dim labsdate
					Dim labsresult
					Dim uwResult
					Dim MRN
					Dim oRS1
					Dim sqltextA
					Dim oRS
					Dim oRS2
					Dim sqltextB
					Dim oRSBW
					Dim sqltextBW
					Dim oRSDR
					Dim sqltextDR
					Dim strValues
					Dim strSQL
					Dim strSQL1
					Dim objParm
					Dim objParm1
					Dim objParm2
					Dim MindRSh
					Dim conn_mind
					Dim conn_mindh
					Dim adCmdText
					Dim MindRS
					Dim blnCriticalError
					Dim blnFirstParameter
					Dim adCmdStoredProc
					Dim sql
					Dim adInteger
					Dim adParamInput
					Function newstr(str)
					newstr = Replace(Replace(str, "'", "''"), CHR(34), "&quot;")
					End Function

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")
					
					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1


					 Set conn_mind = Server.CreateObject("ADODB.Connection")
					conn_mind.Open Session("conn_mind")				
										
					Set conn_mindh = Server.CreateObject("ADODB.Connection")
					conn_mindh.Open Session("conn_mindh")

					Set objCmd3 = Server.CreateObject("ADODB.command")
					Set objParm = Server.CreateObject("ADODB.Parameter")
					Set objRS = Server.CreateObject("ADODB.recordset")

					Set objCmd3.ActiveConnection = oConn
					objCmd3.CommandText = "qpagePatientInfo"
					objCmd3.CommandType = adCmdStoredProc

					objParm.Name = "ID"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.QueryString("ID")

					objCmd3.Parameters.Append objParm

					Set objRS = objCmd3.Execute
					
					MRN = "U" & Replace(objRS("HospitalNum"),"-","")
					
					Set objRS1 = Server.CreateObject("ADODB.Recordset")
                   objRS1.Open "Select MedicareNum From Insurance Where PatientID="&objRS("PatientID")&" and Inactive=0 and Len(MedicareNum)>0 and MedicareNum<>'none' " , oConn, 1, 3 
					
					
					%>
					<table border=0 cellpadding="0" cellspacing="0" width="100%">
					<tr><td align = "left" width="50%"><font size="-3">DEPARTMENT OF HEALTH AND HUMAN SERVICES</font></td>
					    <td align = "right" width="50%"><font size="-3">Form Approved</font></td>
					</tr>
					<tr><td align = "left" width="50%"><font size="-3" >CENTERS FOR MEDICARE & MEDICAID SERVICES</font></td>
					    <td align = "right" width="50%"><font size="-3" >OMB No. 0938-0046</font></td>
					</tr>
					
					<tr><td colspan="2"><hr></td></tr>
					<tr><td colspan="2" align="center"><font face="calibri" size="+1" ><b>END STAGE RENAL DISEASE MEDICAL EVIDENCE REPORT
					<br>MEDICARE ENTITLEMENT AND/OR PATIENT REGISTRATION</b></font></td>
					</tr>
					</table>
					<table border="1" cellpadding="0" cellspacing="0" width="100%" style="border-collapse:collapse;">
					        <tr>
					            <td width="14%"></td>
					            <td width="12%"></td>
					            <td width="20%"></td>
					            <td width="18%"></td>
					            <td width="18%"></td>
					            <td width="18%"></td>
					        </tr>
					        <tr><td colspan="6"><font size="-1"><b>A. COMPLETE FOR ALL ESRD PATIENTS</b>
					            <i>Check one: </i><input type=checkbox  class ="checkbox"> Initial  <input type=checkbox  class ="checkbox"> Re-entitlement <input type=checkbox  class ="checkbox"> Supplemental</font></td>
					        </tr>
					        <tr><td colspan="6"><font size="-1">1. Name <i>(Last, First, Middle Initial)</i><br></font> <%=objRS("Lastname")&", "&objRS("Firstname")&" "&objRS("Middlename")%><br></font></td>
					           
					        </tr>
					        <tr><td colspan="2"><font size="-1">2. Medicare Claim Number<br></font><%if not objRS1.EOF then response.write objRS1("MedicareNum")%>&nbsp;</font></td>
					              <td colspan="2"><font size="-1">3. Social Security Number<br></font><%=objRS("SSN")%>&nbsp;</font></td>
					            <td colspan="2"><font size="-1">4. Date of Birth <i>(mm/dd/yyyy)</i> <br></font><%=objRS("DOB")%></font></td>
					        </tr>
					        <tr><td colspan="4"><font size="-1">5. Patient Mailing Address <i>(Include City, State and Zip)</i><br></font><%=objRS("address")&", "&objRS("City")&", "&objRS("State")&"  "&objRS("Zip")%></font></td>
					             <td colspan="2"><font size="-1">6. Phone Number <i>(including area code)</i> <br></font><%=objRS("HomePhone")%></font></td>
					        </tr>
					        <tr><td><font size="-1">7. Sex<br><input type=checkbox  class ="checkbox" <%if objRS("Gender")="M" then response.write "Checked" %>> Male <input type=checkbox  class ="checkbox" <%if objRS("Gender")="F" then response.write "Checked" %>> Female</font></td>
					              <td colspan="3"><font size="-1">8. Ethnicity<br><input type=checkbox  class ="checkbox"  <%if objRS("Ethnicity")="Hispanic" or objRS("Ethnicity")="Hispanic/Latino" or objRS("Ethnicity")="Mexican" or objRS("Ethnicity")="Puerto Rican (Mainland)" or objRS("Ethnicity")="Puerto Rican (Island)"   then response.write "" else Response.Write "CHECKED"%> /> Not Hispanic/Latino  <input type=checkbox  class ="checkbox" <%if objRS("Ethnicity")="Hispanic" or objRS("Ethnicity")="Hispanic/Latino" or objRS("Ethnicity")="Mexican" or objRS("Ethnicity")="Puerto Rican (Mainland)" or objRS("Ethnicity")="Puerto Rican (Island)"  then Response.Write "CHECKED"%> /> Hispanic/Latino</font><font size="-1"> (Complete Item 9)</font></td>
					            <td colspan="2"><font size="-2">9. Country/Area of Origin or Ancestry<br></font><%if Len(objRS("HomeCountry"))>0 then response.write objRS("HomeCountry") else if objRS("Ethnicity")="Mexican" or objRS("Ethnicity")="Puerto Rican (Mainland)" or objRS("Ethnicity")="Puerto Rican (Island)" then response.write objRS("Ethnicity")%>&nbsp;</td>
					        </tr>
					       
					        <tr><td colspan="5" ><font size="-1">10. Race <i>(Check all that apply)</i>:
					                <table>
					                <tr><td><font size="-1"><input type=checkbox  class ="checkbox"  <%if InStr(objRS("Race"),"White")>0 or InStr(objRS("Ethnicity"),"White")>0 or InStr(objRS("Ethnicity"),"Hispanic")>0 or InStr(objRS("Ethnicity"),"Mexican")>0 or objRS("Ethnicity")="Puerto Rican (Mainland)" or objRS("Ethnicity")="Puerto Rican (Island)"  then Response.Write "CHECKED"%> /> White   <br><input type=checkbox  class ="checkbox"  <%if InStr(objRS("Race"),"Black or African American")>0 or objRS("Ethnicity")="African American"  then Response.Write "CHECKED"%> /> Black or African American <br><input type=checkbox  class ="checkbox"  <%if objRS("Race")="Alaska Native" or InStr(objRS("Race"),"American Indian or Alaska Native")>0 or objRS("Race")="American Indian/Alaska Native" then Response.Write "CHECKED"%> /> American Indian/Alaskan Native<br>Print Name of Enrolled/Principal Tribe __<input style="border:none"  type=text  NAME="" size=8 ></td>
					                    <td><font size="-1"><input type=checkbox  class ="checkbox"  <%if InStr(objRS("Race"),"Asian")>0 or  objRS("Ethnicity")="Filipino" or objRS("Ethnicity")="Japanese" or objRS("Ethnicity")="Chinese" or objRS("Ethnicity")="Asian Indian/Indian Sub-Continent" or objRS("Ethnicity")="Vietnamese" or objRS("Ethnicity")="Korean"  then Response.Write "CHECKED"%> /> Asian  <br> 
                                            <input type=checkbox  class ="checkbox" <%if objRS("Race")="Native Hawaiian or other Pacific Islander"  then Response.Write "CHECKED"%> /> Native Hawaiian or Pacific Islander* <br> *complete Item 9</td>
					                   
					                </tr>
					                
					                </table>
					                </td>
					              <td ><font size="-2">11. Is patient applying for ESRD Medicare coverage?<br><input type=checkbox  class ="checkbox" > Yes  <input type=checkbox  class ="checkbox" > No<br><br></td>
					        </tr>
				<%objRS1.Close
					Set objRS1 = Nothing %>	 
					<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
                objRS1.Open "Select * From Insurance Where PatientID="&objRS("PatientID")&"  and Inactive=0 and (GroupName like '%Medicaid%' or Type like '%Medicaid%' or PlanName like '%Medicaid%') " , oConn, 1, 3 %>
                <%Set objRS2 = Server.CreateObject("ADODB.Recordset")
                objRS2.Open "Select * From Insurance Where PatientID="&objRS("PatientID")&"  and Inactive=0 and ( Type like 'Medicare' ) " , oConn, 1, 3 %>
                 <%Set objRS3 = Server.CreateObject("ADODB.Recordset")
                objRS3.Open "Select * From Insurance Where PatientID="&objRS("PatientID")&"  and Inactive=0 and ( Type like 'Private Insurance' ) " , oConn, 1, 3 %>
                   <%Set objRS4 = Server.CreateObject("ADODB.Recordset")
                objRS4.Open "Select * From Insurance Where PatientID="&objRS("PatientID")&"  and Inactive=0 and ( Type like 'Dpt Veterans Affairs' ) " , oConn, 1, 3 %>
                    <%Set objRS5 = Server.CreateObject("ADODB.Recordset")
                objRS5.Open "Select * From Insurance Where PatientID="&objRS("PatientID")&"  and Inactive=0 and ( Type like 'Medicare Advantage' ) " , oConn, 1, 3 %>
				        
					        <tr><td colspan="3" ><font size="-1">12. Current Medical Coverage <i>(Check all that apply)</i>:
					                <table>
					                <tr><td><font size="-1"><input type=checkbox  class ="checkbox" <%if not objRS1.EOF then Response.Write "CHECKED" %> > Medicaid <input type=checkbox  class ="checkbox" <%if not objRS2.EOF then Response.Write "CHECKED" %>> Medicare <input type=checkbox  class ="checkbox" <%if not objRS3.EOF then Response.Write "CHECKED" %>> Employer Group Health</td>
					                  </tr>
					                <tr><td><font size="-1"><input type=checkbox  class ="checkbox" <%if not objRS4.EOF then Response.Write "CHECKED" %>> DVA <input type=checkbox  class ="checkbox" <%if not objRS5.EOF then Response.Write "CHECKED" %>> Medicare Advantage <input type=checkbox  class ="checkbox" > Other <input type=checkbox  class ="checkbox" > none</td>
					                  </tr>
					                </table>
					                
				<%objRS1.Close
					Set objRS1 = Nothing 
					objRS2.Close
					Set objRS2 = Nothing
					objRS3.Close
					Set objRS3 = Nothing
					objRS4.Close
					Set objRS4 = Nothing
					objRS5.Close
					Set objRS5 = Nothing%>	 
					<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
                objRS1.Open "Select Txdate, KidneyType, TxHeight, TxWeight, ReferralID From Transplants Where PatientID="&objRS("PatientID")&"  and Len(KidneyType)>0 order by TxDate desc " , oConn, 1, 3 %>
                	<%Set objRS2 = Server.CreateObject("ADODB.Recordset")
                objRS2.Open "Select cmHeight, KgWeight  From PreTxClinical Where ReferralID="&objRS1("ReferralID")&"   " , oConn, 1, 3 %>
                	                  
					                </td>
					              <td ><font size="-2">13. Height</font><font size="-2"><br><%if Len(objRS1("TxHeight"))>0 then response.write objRS1("TxHeight") else response.write objRS2("cmHeight") %> CENTIMETERS</td>
					              <td ><font size="-2">14. Dry Weight</font><font size="-2"><br><%If Len(objRS1("TxWeight"))>0 then response.write objRS1("TxWeight") else response.write objRS2("KgWeight") %> KILOGRAMS</td>
					              <td ><font size="-2">15. Primary Cause of Renal Failure </font><font size="-3"><i>(Use code from back of form)</i></font><br>N02.8<br></td>
					        </tr>
					        
					        <tr><td  colspan="2"><font size="-1">16. Employment Status Height <i>(6 mos prior and current status)</i></font>
					                <br><br><br><font size="-2">Prior Current</font>
					                <br><font size="-2"><input type=checkbox  class ="checkbox" > <input type=checkbox  class ="checkbox" <%if  objRS("EmploymentStatus")="Not Working due to Insurance Conflict" or objRS("EmploymentStatus")="Not Working Patient Choice - Other" or objRS("EmploymentStatus")="Inability to Find Work" or objRS("EmploymentStatus")="Demands of Treatment" or objRS("EmploymentStatus")="Not Working Demands of Treatment" or objRS("EmploymentStatus")="Patient Choice - Other" then Response.Write "CHECKED"%>> Unemployed
					                <br><font size="-2"><input type=checkbox  class ="checkbox" > <input type=checkbox  class ="checkbox" <%if  objRS("EmploymentStatus")="Working Full Time" or objRS("EmploymentStatus")="Working, Part Time vs. Full Time Unknown" then Response.Write "CHECKED"%>> Employed Full Time
					                <br><font size="-2"><input type=checkbox  class ="checkbox" > <input type=checkbox  class ="checkbox" <%if  objRS("EmploymentStatus")="Working Part Time due to Patient Choice"  or objRS("EmploymentStatus")="Working Part Time due to Demands of Treatment" or objRS("EmploymentStatus")="Working Part Time due to Disability" or objRS("EmploymentStatus")="Working Part Time due to Insurance Conflict" or objRS("EmploymentStatus")="Working Part Time due to Inability to Find Full Time Work" or objRS("EmploymentStatus")="Working Part Time Reason Unknown" then Response.Write "CHECKED"%>> Employed Part Time
					                <br><font size="-2"><input type=checkbox  class ="checkbox" > <input type=checkbox  class ="checkbox" <%if  objRS("EmploymentStatus")="Not Working Patient Choice - Homemaker"  then Response.Write "CHECKED"%>> Homemaker
					                <br><font size="-2"><input type=checkbox  class ="checkbox" > <input type=checkbox  class ="checkbox" <%if  objRS("EmploymentStatus")="Patient Choice - Retired" then Response.Write "CHECKED"%>> Retired due to Age/Preference
					                <br><font size="-2"><input type=checkbox  class ="checkbox" > <input type=checkbox  class ="checkbox" <%if  objRS("EmploymentStatus")="Disability"  then Response.Write "CHECKED"%>> Retired (Disability)
					                <br><font size="-2"><input type=checkbox  class ="checkbox" > <input type=checkbox  class ="checkbox" > Medical Leave of Absence
					                <br><font size="-2"><input type=checkbox  class ="checkbox" > <input type=checkbox  class ="checkbox" <%if  objRS("EmploymentStatus")="Not Working Patient Choice - Student Full Time/Part Time"  then Response.Write "CHECKED"%>> Student
					                <br>
					                </td>
					            <td colspan="4" ><font size="-2">17. Co-Morbid Conditions <i>(Check all that apply currently and/or during last 10 years)</i> *See instructions
					                <table>
					                <tr><td><font size="-2">a.<input type=checkbox  class ="checkbox" > Congestive heart failure<br>b.<input type=checkbox  class ="checkbox" > Atherosclerotic heart disease ASHD<br>c.<input type=checkbox  class ="checkbox" > Other cardiac disease<br>d.<input type=checkbox  class ="checkbox" > Cerebrovascular disease, CVA, TIA*<br>e.<input type=checkbox  class ="checkbox" > Peripheral vascular disease*<br>f.<input type=checkbox  class ="checkbox" > History of hypertension<br>g.<input type=checkbox  class ="checkbox" > Amputation<br>h.<input type=checkbox  class ="checkbox" > Diabetes, currently on insulin<br>i.<input type=checkbox  class ="checkbox" > Diabetes, on oral medications<br>j.<input type=checkbox  class ="checkbox" > Diabetes, without medications<br>k.<input type=checkbox  class ="checkbox" > Diabetic retinopathy<br>l.<input type=checkbox  class ="checkbox" > Chronic obstructive pulmonary disease<br>m.<input type=checkbox  class ="checkbox" > Tobacco use (current smoker)</td>
					                    <td><font size="-2">n.<input type=checkbox  class ="checkbox" > Malignant neoplasm, Cancer<br>o.<input type=checkbox  class ="checkbox" > Toxic nephropathy<br>p.<input type=checkbox  class ="checkbox" > Alcohol dependence<br>q.<input type=checkbox  class ="checkbox" > Drug dependence*<br>r.<input type=checkbox  class ="checkbox" > Inability to ambulate<br>s.<input type=checkbox  class ="checkbox" > Inability to transfer<br>t.<input type=checkbox  class ="checkbox" > Needs assistance with daily activities<br>u.<input type=checkbox  class ="checkbox" > Institutionalized<br>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<input type=checkbox  class ="checkbox" > 1. Assisted Living<br>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<input type=checkbox  class ="checkbox" > 2. Nursing Home<br>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<input type=checkbox  class ="checkbox" > 3. Other Institution<br>v.<input type=checkbox  class ="checkbox" > Non-renal congenital abnormality<br>w.<input type=checkbox  class ="checkbox" > None</td>
					                  </tr>
					                </table>
					                </td>
					         </tr>
					         <tr>
					            <td colspan="6" ><font size="-2">18. Prior to ESRD therapy:
					                <table border=0 cellpadding="0" cellspacing="0" width="100%">
					                <tr><td ><font size="-2">a. Did patient receive exogenous erythropoetin or equivalent?</td>
					                    <td ><font size="-2"><input type=checkbox class ="checkbox"> Yes</td>
					                    <td ><font size="-2"><input type=checkbox class ="checkbox"> No</td>
					                    <td><font size="-2"><input type=checkbox class ="checkbox"> Unknown</td>
					                    <td><font size="-2">If Yes, answer:</td>
					                    <td><font size="-2"><input type=checkbox class ="checkbox"> 6-12 months</td>
					                    <td><font size="-2"><input type=checkbox class ="checkbox"> >12 months</td>
					                  </tr>
					                  <tr><td><font size="-2">b. Was patient under care of a nephrologist?</td>
					                    <td ><font size="-2"><input type=checkbox class ="checkbox"> Yes</td>
					                    <td><font size="-2"><input type=checkbox class ="checkbox"> No</td>
					                    <td><font size="-2"><input type=checkbox class ="checkbox"> Unknown</td>
					                    <td><font size="-2">If Yes, answer:</td>
					                    <td><font size="-2"><input type=checkbox class ="checkbox"> 6-12 months</td>
					                    <td><font size="-2"><input type=checkbox class ="checkbox"> >12 months</td>
					                  </tr>
					                  <tr><td><font size="-2">c. Was patient under care of a kidney dietitian?</td>
					                    <td ><font size="-2"><input type=checkbox class ="checkbox"> Yes</td>
					                    <td><font size="-2"><input type=checkbox class ="checkbox"> No</td>
					                    <td><font size="-2"><input type=checkbox class ="checkbox"> Unknown</td>
					                    <td><font size="-2">If Yes, answer:</td>
					                    <td><font size="-2"><input type=checkbox class ="checkbox"> 6-12 months</td>
					                    <td><font size="-2"><input type=checkbox class ="checkbox"> >12 months</td>
					                  </tr>
					                  <tr><td><font size="-2">d. What access was used on first outpatient dialysis:</td>
					                    <td><font size="-2"><input type=checkbox class ="checkbox"> AVF</td>
					                    <td><font size="-2"><input type=checkbox class ="checkbox"> Graft</td>
					                    <td><font size="-2"><input type=checkbox class ="checkbox"> Catheter</td>
					                    <td><font size="-2"><input type=checkbox class ="checkbox"> Other</td>
					                    <td><font size="-2"></td>
					                    <td><font size="-2"></td>
					                  </tr>
					                  <tr><td><font size="-2">&nbsp;&nbsp;&nbsp;if not AVF, then: Is maturing AVF present?</td>
					                    <td><font size="-2"><input type=checkbox class ="checkbox"> Yes</td>
					                    <td><font size="-2"><input type=checkbox class ="checkbox"> No</td>
					                    <td><font size="-2"></td>
					                    <td><font size="-2"></td>
					                    <td><font size="-2"></td>
					                    <td><font size="-2"></td>
					                  </tr>
					                  <tr><td><font size="-2">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Is maturing graft present?</td>
					                    <td><font size="-2"><input type=checkbox class ="checkbox"> Yes</td>
					                    <td><font size="-2"><input type=checkbox class ="checkbox" >No</td>
					                    <td><font size="-2"></td>
					                    <td><font size="-2"></td>
					                    <td><font size="-2"></td>
					                    <td><font size="-2"></td>
					                  </tr>
					                </table>
					                </td>
					         </tr>
					         <tr>
					            <td colspan="6" ><font size="-2">19. Laboratory Values Within <b>45</b> Days Prior to the Most Recent ESRD Episode. (Lipid Profile within 1 Year of Most Recent ESRD Episode).</td>
					           </tr> 
					         <tr><td colspan="6" >
					            <table border=1 cellpadding="0" cellspacing="0" width="100%">
					            <tr><td style="height:10px;" bgcolor=black align=center><font size="-2" color=white>LABORATORY TEST</font></td>
					                <td style="height:10px;" bgcolor=black align=center><font size="-2" color=white>VALUE</font></td>
					                <td bgcolor=black align=center><font size="-2" color=white>DATE</font></td>
					                <td bgcolor=black align=center><font size="-2" color=white>LABORATORY TEST</font></td>
					                <td bgcolor=black align=center><font size="-2" color=white>VALUE</font></td>
					                <td bgcolor=black align=center><font size="-2" color=white>DATE</font></td>
					            </tr>
					            
					            <%
					             sql = "SELECT l.collect_dttm, result=isnull(l.result,-1)" & _
		                        " FROM pat_id i1,pat_id i2,vw_lab_batt_result_mcode l" & _
		                        " WHERE i1.id = '" & MRN & "'" & _
		                        " AND i1.ent_id = i2.ent_id" & _
		                        " AND i2.id = l.pat_no" & _
		                        " AND l.collect_dttm <= dateadd(d,1,'"&objRS1("Txdate")&"') " & _
		                        " AND l.test_mcode ='ALB' "& _
		                        " AND l.result IS NOT NULL "& _
		                        " ORDER BY l.collect_dttm  desc"
            						
					            Set MindRS = conn_mind.Execute(sql)
					            If MindRS.EOF then
					            uwDate = "1/1/1900"
					            Else
					            uwDate = MindRS("collect_dttm")
					            uwResult= Round(MindRS("result"),2)
					            End IF
					            Set MindRSh = conn_mindh.Execute(sql)
					            If MindRSh.EOF then
					            hmcDate = "1/1/1900"
					            Else
					            hmcDate = MindRSh("collect_dttm")
					            hmcResult = Round(MindRSh("result"),2)
					            End IF
					            
					            If CDate(uwDate) > CDate(hmcDate)  Then
		                          labsdate = uwDate
		                          labsresult = uwResult
		                        ElseIf CDate(hmcDate) > CDate(uwDate)  Then
		                         labsdate = hmcDate
		                         labsresult = hmcResult
		                       
		                        End If	           
					            
					             %>
					            
					            <tr><td  ><font size="-2" >a.1. Serum Albumin (g/dl)</font></td>
					                <td  align=center><font size="-2" ><%=labsresult%></font></td>
					                <td align=center><font size="-2" ><%=FormatDateTime(labsdate,2)%></font></td>
					                
					                
					              <%
                            MindRS.Close
                            Set MindRS = Nothing 
                            MindRSh.Close
                            Set MindRSh = Nothing  %>   
                            
                            
                             <%
					             sql = "SELECT l.collect_dttm, result=isnull(l.result,-1)" & _
		                        " FROM pat_id i1,pat_id i2,vw_lab_batt_result_mcode l" & _
		                        " WHERE i1.id = '" & MRN & "'" & _
		                        " AND i1.ent_id = i2.ent_id" & _
		                        " AND i2.id = l.pat_no" & _
		                        " AND l.collect_dttm <= dateadd(d,1,'"&objRS1("Txdate")&"') " & _
		                        " AND l.test_mcode in ('A1C','A1CRPD') "& _
		                        " AND l.result IS NOT NULL "& _
		                        " ORDER BY l.collect_dttm  desc"
            						
					            Set MindRS = conn_mind.Execute(sql)
					            If MindRS.EOF then
					            uwDate = "1/1/1900"
					            Else
					            uwDate = MindRS("collect_dttm")
					            uwResult= Round(MindRS("result"),2)
					            End IF
					            Set MindRSh = conn_mindh.Execute(sql)
					            If MindRSh.EOF then
					            hmcDate = "1/1/1900"
					            Else
					            hmcDate = MindRSh("collect_dttm")
					            hmcResult = Round(MindRSh("result"),2)
					            End IF
					            
					            If CDate(uwDate) > CDate(hmcDate)  Then
		                          labsdate = uwDate
		                          labsresult = uwResult
		                        ElseIf CDate(hmcDate) > CDate(uwDate)  Then
		                         labsdate = hmcDate
		                         labsresult = hmcResult
		                       
		                        End If	           
					            
					             %>        
					                <td  ><font size="-2" >d. HbA1c</font></td>
					                <td  align=center><font size="-2" ><%=labsresult%> %</font></td>
					                <td align=center><font size="-2" ><%=FormatDateTime(labsdate,2)%></font></td>
					            </tr>
					            
					               <%
                            MindRS.Close
                            Set MindRS = Nothing 
                            MindRSh.Close
                            Set MindRSh = Nothing  %>   
					             <tr><td  ><font size="-2" >a.2. Serum Albumin Lower Limit</font></td>
					                <td  align=center><font size="-2" ><input style="border:none"  type=text  NAME="" size="3" ></font></td>
					                <td align=center><font size="-2" ><input style="border:none"  type=text  NAME="" size="5" ></font></td>
					                <td  ><font size="-2" >e. Lipid Profile TC</font></td>
					                <td  align=center><font size="-2" ><input style="border:none"  type=text  NAME="" size="3" ></font></td>
					                <td  align=center><font size="-2" ><input style="border:none"  type=text  NAME="" size="5" ></font></td>
					            </tr>
					             <tr><td  ><font size="-2" >a.3. Lab Method Used (BCG or BCP)Serum Albumin (g/dl)</font></td>
					                <td  align=center><font size="-2" ><input style="border:none"  type=text  NAME="" size="3" ></font></td>
					                <td align=center><font size="-2" ><input style="border:none"  type=text  NAME="" size="5" ></font></td>
					                
					         <%
					             sql = "SELECT l.collect_dttm, result=isnull(l.result,-1)" & _
		                        " FROM pat_id i1,pat_id i2,vw_lab_batt_result_mcode l" & _
		                        " WHERE i1.id = '" & MRN & "'" & _
		                        " AND i1.ent_id = i2.ent_id" & _
		                        " AND i2.id = l.pat_no" & _
		                        " AND l.collect_dttm <= dateadd(d,1,'"&objRS1("Txdate")&"') " & _
		                        " AND l.test_mcode ='LDL' "& _
		                        " AND l.result IS NOT NULL "& _
		                        " ORDER BY l.collect_dttm  desc"
            						
					            Set MindRS = conn_mind.Execute(sql)
					            If MindRS.EOF then
					            uwDate = "1/1/1900"
					            Else
					            uwDate = MindRS("collect_dttm")
					            uwResult= Round(MindRS("result"),2)
					            End IF
					            Set MindRSh = conn_mindh.Execute(sql)
					            If MindRSh.EOF then
					            hmcDate = "1/1/1900"
					            Else
					            hmcDate = MindRSh("collect_dttm")
					            hmcResult = Round(MindRSh("result"),2)
					            End IF
					            
					            If CDate(uwDate) > CDate(hmcDate)  Then
		                          labsdate = uwDate
		                          labsresult = uwResult
		                        ElseIf CDate(hmcDate) > CDate(uwDate)  Then
		                         labsdate = hmcDate
		                         labsresult = hmcResult
		                       
		                        End If	           
					            
					             %>        
					                
					                <td align=center ><font size="-2" >LDL</font></td>
					                 <td  align=center><font size="-2" ><%=labsresult%></font></td>
					                <td align=center><font size="-2" ><%=FormatDateTime(labsdate,2)%></font></td>
					            </tr>
					            <%
                            MindRS.Close
                            Set MindRS = Nothing 
                            MindRSh.Close
                            Set MindRSh = Nothing  %> 
					            <%
					             sql = "SELECT l.collect_dttm, result=isnull(l.result,-1)" & _
		                        " FROM pat_id i1,pat_id i2,vw_lab_batt_result_mcode l" & _
		                        " WHERE i1.id = '" & MRN & "'" & _
		                        " AND i1.ent_id = i2.ent_id" & _
		                        " AND i2.id = l.pat_no" & _
		                        " AND l.collect_dttm <= dateadd(d,1,'"&objRS1("Txdate")&"') " & _
		                        " AND l.test_mcode ='CRE' "& _
		                        " AND l.result IS NOT NULL "& _
		                        " ORDER BY l.collect_dttm  desc"
            						
					            Set MindRS = conn_mind.Execute(sql)
					            If MindRS.EOF then
					            uwDate = "1/1/1900"
					            Else
					            uwDate = MindRS("collect_dttm")
					            uwResult= Round(MindRS("result"),2)
					            End IF
					            Set MindRSh = conn_mindh.Execute(sql)
					            If MindRSh.EOF then
					            hmcDate = "1/1/1900"
					            Else
					            hmcDate = MindRSh("collect_dttm")
					            hmcResult = Round(MindRSh("result"),2)
					            End IF
					            
					            If CDate(uwDate) > CDate(hmcDate)  Then
		                          labsdate = uwDate
		                          labsresult = uwResult
		                        ElseIf CDate(hmcDate) > CDate(uwDate)  Then
		                         labsdate = hmcDate
		                         labsresult = hmcResult
		                       
		                        End If	           
					            
					             %>
					            
					             <tr><td  ><font size="-2" >b. Serum Creatinine (mg/dl)</font></td>
					                <td  align=center><font size="-2" ><%=labsresult%></font></td>
					                <td align=center><font size="-2" ><%=FormatDateTime(labsdate,2)%></font></td>
					               
					              <%
                            MindRS.Close
                            Set MindRS = Nothing 
                            MindRSh.Close
                            Set MindRSh = Nothing  %>   
                            
                            
                             <%
					             sql = "SELECT l.collect_dttm, result=isnull(l.result,-1)" & _
		                        " FROM pat_id i1,pat_id i2,vw_lab_batt_result_mcode l" & _
		                        " WHERE i1.id = '" & MRN & "'" & _
		                        " AND i1.ent_id = i2.ent_id" & _
		                        " AND i2.id = l.pat_no" & _
		                        " AND l.collect_dttm <= dateadd(d,1,'"&objRS1("Txdate")&"') " & _
		                        " AND l.test_mcode ='HDL' "& _
		                        " AND l.result IS NOT NULL "& _
		                        " ORDER BY l.collect_dttm  desc"
            						
					            Set MindRS = conn_mind.Execute(sql)
					            If MindRS.EOF then
					            uwDate = "1/1/1900"
					            Else
					            uwDate = MindRS("collect_dttm")
					            uwResult= Round(MindRS("result"),2)
					            End IF
					            Set MindRSh = conn_mindh.Execute(sql)
					            If MindRSh.EOF then
					            hmcDate = "1/1/1900"
					            Else
					            hmcDate = MindRSh("collect_dttm")
					            hmcResult = Round(MindRSh("result"),2)
					            End IF
					            
					            If CDate(uwDate) > CDate(hmcDate)  Then
		                          labsdate = uwDate
		                          labsresult = uwResult
		                        ElseIf CDate(hmcDate) > CDate(uwDate)  Then
		                         labsdate = hmcDate
		                         labsresult = hmcResult
		                       
		                        End If	           
					            
					             %>
					                <td align=center ><font size="-2" >HDL</font></td>
					                 <td  align=center><font size="-2" ><%=labsresult%></font></td>
					                <td align=center><font size="-2" ><%=FormatDateTime(labsdate,2)%></font></td>
					            </tr>
					            
					        <%
                            MindRS.Close
                            Set MindRS = Nothing 
                            MindRSh.Close
                            Set MindRSh = Nothing  %> 
                            
                            
                            <%
					             sql = "SELECT l.collect_dttm, result=isnull(l.result,-1)" & _
		                        " FROM pat_id i1,pat_id i2,vw_lab_batt_result_mcode l" & _
		                        " WHERE i1.id = '" & MRN & "'" & _
		                        " AND i1.ent_id = i2.ent_id" & _
		                        " AND i2.id = l.pat_no" & _
		                        " AND l.collect_dttm <= dateadd(d,1,'"&objRS1("Txdate")&"') " & _
		                        " AND l.test_mcode ='HB' "& _
		                        " AND l.result IS NOT NULL "& _
		                        " ORDER BY l.collect_dttm  desc"
            						
					            Set MindRS = conn_mind.Execute(sql)
					            If MindRS.EOF then
					            uwDate = "1/1/1900"
					            Else
					            uwDate = MindRS("collect_dttm")
					            uwResult= Round(MindRS("result"),2)
					            End IF
					            Set MindRSh = conn_mindh.Execute(sql)
					            If MindRSh.EOF then
					            hmcDate = "1/1/1900"
					            Else
					            hmcDate = MindRSh("collect_dttm")
					            hmcResult = Round(MindRSh("result"),2)
					            End IF
					            
					            If CDate(uwDate) > CDate(hmcDate)  Then
		                          labsdate = uwDate
		                          labsresult = uwResult
		                        ElseIf CDate(hmcDate) > CDate(uwDate)  Then
		                         labsdate = hmcDate
		                         labsresult = hmcResult
		                       
		                        End If	           
					            
					             %>     
					             <tr><td  ><font size="-2" >c. Hemoglobin (g/dl)</font></td>
					                <td  align=center><font size="-2" ><%=labsresult%></font></td>
					                <td align=center><font size="-2" ><%=FormatDateTime(labsdate,2)%></font></td>
					        
					          <%
                            MindRS.Close
                            Set MindRS = Nothing 
                            MindRSh.Close
                            Set MindRSh = Nothing  %>  
					        
					        <%
					             sql = "SELECT l.collect_dttm, result=isnull(l.result,-1)" & _
		                        " FROM pat_id i1,pat_id i2,vw_lab_batt_result_mcode l" & _
		                        " WHERE i1.id = '" & MRN & "'" & _
		                        " AND i1.ent_id = i2.ent_id" & _
		                        " AND i2.id = l.pat_no" & _
		                        " AND l.collect_dttm <= dateadd(d,1,'"&objRS1("Txdate")&"') " & _
		                        " AND l.test_mcode ='TRIG' "& _
		                        " AND l.result IS NOT NULL "& _
		                        " ORDER BY l.collect_dttm  desc"
            						
					            Set MindRS = conn_mind.Execute(sql)
					            If MindRS.EOF then
					            uwDate = "1/1/1900"
					            Else
					            uwDate = MindRS("collect_dttm")
					            uwResult= Round(MindRS("result"),2)
					            End IF
					            Set MindRSh = conn_mindh.Execute(sql)
					            If MindRSh.EOF then
					            hmcDate = "1/1/1900"
					            Else
					            hmcDate = MindRSh("collect_dttm")
					            hmcResult = Round(MindRSh("result"),2)
					            End IF
					            
					            If CDate(uwDate) > CDate(hmcDate)  Then
		                          labsdate = uwDate
		                          labsresult = uwResult
		                        ElseIf CDate(hmcDate) > CDate(uwDate)  Then
		                         labsdate = hmcDate
		                         labsresult = hmcResult
		                       
		                        End If	           
					            
					             %>        
					                
					                <td align=center ><font size="-2" >TG</font></td>
					               <td  align=center><font size="-2" ><%=labsresult%></font></td>
					                <td align=center><font size="-2" ><%=FormatDateTime(labsdate,2)%></font></td>
					            </tr>
					            </table>
					          <%
                            MindRS.Close
                            Set MindRS = Nothing 
                            MindRSh.Close
                            Set MindRSh = Nothing  %>    
					          </td>
					         </tr>  
					         <tr><td colspan="6"><font size="-1"><b>B. COMPLETE FOR ALL ESRD PATIENTS IN DIALYSIS TREATMENT</b></font></td>
					         </tr>  
					         <tr> <td colspan="2"><font size="-1">20. Name of Dialysis Facility<br><input style="border:none"  type=text  NAME="" size="40" ></font></td>
					              <td colspan="4"><font size="-1">21. Medicare Provider Number <i>(for item 20)</i><br><input style="border:none"  type=text  NAME="" size="30" ></font></td>
					        </tr>
					        <tr> <td colspan="2"><font size="-2">22. Primary Dialysis Setting<br><input type=checkbox  class ="checkbox"> Home  <input type=checkbox  class ="checkbox"> Dialysis Facility/Center <input type=checkbox  class ="checkbox"> SNF/Long Term Care Facility<br><br></td>
					              <td colspan="4"><font size="-2">23. Primary Type of Dialysis<br><input type=checkbox  class ="checkbox"> Hemodialysis (Seesion per week_<input style="border:none"  type=text  NAME="" size="1" >/hours per session_<input style="border:none"  type=text  NAME="" size="1" >)<br><input type=checkbox  class ="checkbox"> CAPD <input type=checkbox  class ="checkbox"> CCPD <input type=checkbox  class ="checkbox"> Other </td>
					        </tr>
					        <tr> <td colspan="2"><font size="-2">24. Date Regular Chronic Dialysis Began <i>(mm/dd/yyyy)</i><br><input style="border:none"  type=text  NAME="" size="10" ></td>
					              <td colspan="4"><font size="-2">25. Date Patient Started Chronic Dialysis at Current Facility <i>(mm/dd/yyyy)</i><br><input style="border:none"  type=text  NAME="" size="10" ></td>
					        </tr>
					         <tr> <td colspan="2"><font size="-2">26. Has patient been informed of kidney transplant options?<br><input type=checkbox  class ="checkbox" > Yes  <input type=checkbox  class ="checkbox" > No</td>
					              <td colspan="4"><font size="-2">27. If patient NOT informed of transplant options, please check all that apply:<br><input type=checkbox  class ="checkbox" >Medically unfit &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<input type=checkbox  class ="checkbox" >Patient declines information <input type=checkbox  class ="checkbox" >Unsuitable due to age<br><input type=checkbox  class ="checkbox" >Patient has not been assessed <input type=checkbox  class ="checkbox" >Psychologically unfit &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<input type=checkbox  class ="checkbox" >Other</td>
					        </tr>
					       </table>
					<table border=0 cellpadding="0" cellspacing="0" width="100%">
					<tr><td align = "left" width="50%"><font size="-3">FORM CMS-2728-U3 (03/06)</font></td>
					    <td align = "right" width="50%"><font size="-3">1</font></td>
					</tr>
					
					</table>
					<p style="page-break-before: always">
					 <table border="1" cellpadding="0" cellspacing="0" width="100%" style="border-collapse:collapse;">
					        <tr>
					            <td width="15%"></td>
					            <td width="13%"></td>
					            <td width="20%"></td>
					            <td width="18%"></td>
					            <td width="16%"></td>
					            <td width="18%"></td>
					        </tr>
					        <tr><td colspan="6"><font size="-1"><b>C. COMPLETE FOR ALL KIDNEY TRANSPLANT PATIENTS</b></font></td>
					         </tr>
					       
					        <tr><td colspan="2"><font size="-1">28. Date of Transplant <i>(mm/dd/yyyy)</i><br></font><%=objRS1("TxDate") %></td>
					            <td colspan="2"><font size="-1">29. Name of Transplant Hospital<br></font>UW Medical Center</td>
					            <td colspan="2"><font size="-1">30. Medicare Provider Number for Item 29 <br></font>50-0008</td>
					        </tr>
					         <tr><td colspan="6"><font size="-1">Date patient was admitted as an inpatient to a hospital in preparation for, or anticipation of, a kidney transplant prior to the date of actual transplantation.</font></td>
					         </tr>
					       
					        <tr><td colspan="2"><font size="-2">31. Enter Date <i>(mm/dd/yyyy)</i><br></font><input style="border:none"  type=text  NAME="" size="10" >&nbsp;</td>
					            <td colspan="2"><font size="-2">32. Name of Preparation Hospital<br></font><input style="border:none"  type=text  NAME="" size="30" >&nbsp;</td>
					            <td colspan="2"><font size="-2">33. Medicare Provider Number for Item 32 <br></font><input style="border:none"  type=text  NAME="" size="10" >&nbsp;</td>
					        </tr>
					        <tr>  <td colspan="3"><font size="-1">34. Current Status of Transplant <i>(if functioning, skip items 36 and 37)</i><br><input type=checkbox  class ="checkbox"> Functioning <input type=checkbox  class ="checkbox"> Non-Functioning</font></td>
					              <td colspan="3"><font size="-1">35. Type of Donor<br><input type=checkbox  class ="checkbox" <%if InStr(objRS1("KidneyType"),"Cadaveric")  then Response.Write "CHECKED"%> > Deceased <input type=checkbox  class ="checkbox" <%if objRS1("KidneyType")="Living Related" or objRS1("KidneyType")="Right Living Related"  or objRS1("KidneyType")="Left Living Related"  then Response.Write "CHECKED"%>> Living Related <input type=checkbox  class ="checkbox" <%if objRS1("KidneyType")="Living Unrelated" or objRS1("KidneyType")="Right Living Unrelated"  or objRS1("KidneyType")="Left Living Unrelated"  then Response.Write "CHECKED"%>> Living Unrelated</font></td>
					        </tr>
					        <tr>  <td colspan="3"><font size="-1">36. If Non-Functioning, Date of Return to Regular Dialysis <i>(mm/dd/yyyy)</i><br><input style="border:none"  type=text  NAME="" size="10" ></td>
					              <td colspan="3"><font size="-1">37. Current Dialysis Treatment Site<br><input type=checkbox  class ="checkbox"> Home <input type=checkbox  class ="checkbox"> Dialysis Facility/Center <input type=checkbox  class ="checkbox"> SNF/Long Term Care Facility</font></td>
					        </tr>
					        <tr><td colspan="6"><font size="-1"><b>D. COMPLETE FOR ESRD SELF-DIALYSIS TRAINING PATIENTS (MEDICARE APPLICANTS ONLY)</b></font></td>
					         </tr>
					       
					        
					        <tr>  <td colspan="3"><font size="-1">38. Name of Training Provider <br><input style="border:none"  type=text  NAME="" size="30" >&nbsp;</font></td>
					              <td colspan="3"><font size="-1">39. Medicare Provider Number of Training Provider (for Item 38)<br><input style="border:none"  type=text  NAME="" size="10" >&nbsp;</font></td>
					        </tr>
					        <tr>  <td colspan="3"><font size="-1">40. Date Training Began <i>(mm/dd/yyyy)</i><br><input style="border:none"  type=text  NAME="" size="10" ></td>
					              <td colspan="3"><font size="-1">41. Type of Training<br><input type=checkbox  class ="checkbox"> Hemodialysis a.<input type=checkbox  class ="checkbox"> Home b.<input type=checkbox  class ="checkbox"> In Center<br><input type=checkbox  class ="checkbox"> CAPD <input type=checkbox  class ="checkbox"> CCPD <input type=checkbox  class ="checkbox"> Other</font></td>
					        </tr>
					        <tr>  <td colspan="3"><font size="-2">42. This Patient is Expected to Complete (or has completed) Training and will Self-dialyze on a Regular Basis.<br><input type=checkbox  class ="checkbox"> Yes <input type=checkbox  class ="checkbox"> No</font></td>
					              <td colspan="3"><font size="-2">43. Date When Patient Completed, or is Expected to Complete, Training <i>(mm/dd/yyyy)</i><br><input style="border:none"  type=text  NAME="" size="10" >&nbsp;</font></td>
					        </tr>
					        <tr><td colspan="6"><font size="-1"><b><i>I certify that above self-dialysis training information is correct and is based on consideration of all pertinent medical, psychological, and sociological factors as reflectedin records kept by this training facility.</i></b></font></td>
					         </tr>
					         <tr><td colspan="6"><font size="-1">44. Printed Name and Signature of Physician personally familiar with the patient's training</font></td>
					         </tr>
					         <tr><td colspan="2"><font size="-2">a.) Printed Name<br></font><input style="border:none"  type=text  NAME="" size="20" >&nbsp;</td>
					            <td ><font size="-2">b.) Signature<br><br></font></td>
					            <td ><font size="-2">c.) Date <i>(mm/dd/yyyy)</i><br></font><input style="border:none"  type=text  NAME="" size="10" >&nbsp;</td>
					            <td colspan="2"><font size="-2">45. UPIN of Physician in Item 44<br></font><input style="border:none"  type=text  NAME="" size="10" >&nbsp;</td>
					        </tr>
					         <tr><td colspan="6"><font size="-1"><b>E. PHYSICIAN IDENTIFICATION</b></font></td>
					         </tr>
					         <tr><td colspan="2"><font size="-2">46. Attending Physician <i>(Print)</i><br></font><input style="border:none"  type=text  NAME="" size="20" >&nbsp;</td>
					            <td colspan="2"><font size="-2">47. Physician's Phone No. <i>(Include Area Code)</i><br></font><input style="border:none"  type=text  NAME="" size="20" >&nbsp;</td>
					            <td colspan="2"><font size="-2">48. UPIN of Physician in Item 46<br></font><input style="border:none"  type=text  NAME="" size="10" >&nbsp;</td>
					        </tr>
					        <tr><td colspan="6"><font size="-2"><b>PHYSICIAN ATTESTATION <i><br>I certify, under penalty of perjury, that the informationon this form is correct to the best of my knowledge and belief. Based on diagnostic tests and laboratory findings, I further certify that this patient has reached the stage of renal impairment that appears irreversibleand permanent and requires a regular course of dialysis or kidney transplant to maintain life. I understand that this information is intended for use in establishing the patient's entitlement to Medicare benefits and that any falsification, misrepresentation, or concealment of essential information may subject me to fine, imprisonment, civil penalty, or othercivil sanctions under applicable Federal laws.</i></b></font></td>
					         </tr>
					         <tr><td colspan="4"><font size="-1">49. Attending Physcian's Signature of Attestation <i>(Same as Item 46)</i><br><br></font></td>
					            <td colspan="2"><font size="-1">50. Date <i>(mm/dd/yyyy)</i><br></font><input style="border:none"  type=text  NAME="" size="10" >&nbsp;</td>
					         </tr>
					         <tr><td colspan="4"><font size="-1">51. Physcian Recertification Signature<br><br></font></td>
					            <td colspan="2"><font size="-1">52. Date <i>(mm/dd/yyyy)</i><br></font><input style="border:none"  type=text  NAME="" size="10" >&nbsp;</td>
					         </tr>
					         <tr><td colspan="6"><font size="-1">53. Remarks<br><input style="border:none"  type=text  NAME="" size="80" >&nbsp;<br><br><br><br></font></td>
					           </tr>
					           <tr><td colspan="6"><font size="-1"><b>F. OBTAIN SIGNATURE FROM PATIENT</b></font></td>
					         </tr>
					         <tr><td colspan="6"><font size="-2"><b><i>I hereby authorize any physican, hospital, agency, or other organization to disclose any medical records or other information about my medical condition to the Department of Health and Human Services for purposes of reviewing my application for Medicare entitlement under the Social Security Act and/or for scientific research.</i></b></font></td>
					         </tr> 
					         <tr><td colspan="4"><font size="-1">54. Signature of Patient <i>(Signature by mark must be witnessed.)</i><br><br></font></td>
					            <td colspan="2"><font size="-1">55. Date <i>(mm/dd/yyyy)</i><br></font><input style="border:none"  type=text  NAME="" size="10" >&nbsp;</td>
					         </tr>
					         <tr><td colspan="6"><font size="-1"><b>G. PRIVACY STATEMENT</b></font></td>
					         </tr>
					         <tr><td colspan="6"><font size="-2">The collection of this information is authorized by Section 226A of the Social Security Act. The information provided will be used to determined if an individual is entitled to Medicare under the End Stage Renal Disease provisions of the law. The information will be maintained in system No. 09-70-0520, "End Stage Renal Disease Program Management and Medical Information System (ESRD PMMIS)", published in the Federal Register, Vol. 67, No. 116, June 17, 2002, pages 41244-41250 or as updated and published. Collection of your Social Security number is authorized by Executive Order 9397. Furnishing the information on this form is voluntary, but failure to do so may result in denial of Medicare benefits. Information from the 
					         ESRD PMMIS may be given to a congressional office in response to an inquiry from the congressional office made at the request of the individual; an individual or organization for research, demonstration, evaluation, or epidemiologic project related to the prevention of disease or disability, or the restoration or maintenance of health. Additional disclosures may be found in the <i>Federal Register</i> notice cited above. You should be aware that P.L. 100-503, the Computer Matching and Privacy Protection Act of 1988, permits the government to verify information by way of computer matches.</font></td>
					         </tr>
					   </table>
					<table border=0 cellpadding="0" cellspacing="0" width="100%">
					<tr><td align = "left" width="50%"><font size="-3">FORM CMS-2728-U3 (03/06)</font></td>
					    <td align = "right" width="50%"><font size="-3">2</font></td>
					</tr>
					
					</table>      
					
                    
				<%	'Close and dereference database objects
                    
					objRS1.Close
					Set objRS1 = Nothing
					objRS2.Close
					Set objRS2 = Nothing
					

					objRS.Close
					Set objRS = Nothing
					Set objParm = Nothing
					Set objCmd3 = Nothing
				
					conn_mind.Close
					Set conn_mind = Nothing
					
					conn_mindh.Close
					Set conn_mindh = Nothing
					
		
					oConn.Close
					Set oConn = Nothing
			%>
					
	</body>

</html>

