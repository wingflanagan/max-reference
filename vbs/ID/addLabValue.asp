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


<!-- Original:  Nannette Thacker -->
<!-- http://www.shiningstar.net -->
<!-- Begin
function checkNumeric(objName,minval, maxval,comma,period,hyphen)
{
	var numberfield = objName;
	if (chkNumeric(objName,minval,maxval,comma,period,hyphen) == false)
	{
		numberfield.select();
		numberfield.focus();
		return false;
	}
	else
	{
		return true;
	}
}

function chkNumeric(objName,minval,maxval,comma,period,hyphen)
{
// only allow 0-9 be entered, plus any values passed
// (can be in any order, and don't have to be comma, period, or hyphen)
// if all numbers allow commas, periods, hyphens or whatever,
// just hard code it here and take out the passed parameters
var checkOK = "0123456789" + comma + period + hyphen;
var checkStr = objName;
var allValid = true;
var decPoints = 0;
var allNum = "";

for (i = 0;  i < checkStr.value.length;  i++)
{
ch = checkStr.value.charAt(i);
for (j = 0;  j < checkOK.length;  j++)
if (ch == checkOK.charAt(j))
break;
if (j == checkOK.length)
{
allValid = false;
break;
}
if (ch != ",")
allNum += ch;
}
if (!allValid)
{
alertsay = "Please enter only these values \""
alertsay = alertsay + checkOK + "\" in the \"" + checkStr.name + "\" field."
alert(alertsay);
return (false);
}

// set the minimum and maximum
var chkVal = allNum;
var prsVal = parseInt(allNum);
if (chkVal != "" && !(prsVal >= minval && prsVal <= maxval))
{
alertsay = "Please enter a value greater than or "
alertsay = alertsay + "equal to \"" + minval + "\" and less than or "
alertsay = alertsay + "equal to \"" + maxval + "\" in the \"" + checkStr.name + "\" field."
alert(alertsay);
return (false);
}
}
//  End -->


</SCRIPT>


	</head>

	<body bgcolor=white>
		<table border="0" cellpadding="0" cellspacing="0">
			
			<tr>

					<p>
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
					Dim objCmd1
					Dim objCmd2
					Dim objCmd3
					Dim objCmd4
					Dim oConn
					Dim iDate
					Dim jDate
					Dim iblank
					Dim iAdd
					Dim previousValue
					Dim strValues
					Dim strSQL
					Dim strSQL1
					Dim objParm
					Dim objParm1
					Dim objParm2
					Dim adCmdText
					Dim objRSTest

					Dim blnCriticalError
					Dim blnFirstParameter
					Dim adCmdStoredProc
					Dim adInteger
					Dim adParamInput
					Dim adVarChar
					Dim adDate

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

					Set objRS2 = objCmd2.Execute
					%>

					
				<td valign="top" width="597">

					<table border="0" cellpadding="0" cellspacing="0" width="100%" >
						<tr><td colspan="3" align=center><Font color="#191995" face="Arial Black" >INFECTIOUS DISEASE CLINIC</td></tr>
						<tr bgcolor="#dbdbdb" align="right">
						<td  align="left" width="45%">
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
		

								
					<Table border=1 cellpadding="0" cellspacing="0" width="100%">
						<tr><form action="LabValue.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
									<input type="hidden" name="ActionFromAddLabValue" value="Add">
							<td></td>
							<td colspan="13" align="left"><font face="Arial Black">Chemistry</font></td>
						</tr>
						<tr>
							<td width="11%" bgcolor="#dbdbdb"><font size="-2">Date</font></td>
							<td align="center" width="5%" bgcolor="#dbdbdb"><font size="-2">Na</font></td>
							<td align="center" width="5%" bgcolor="#dbdbdb"><font size="-2">K+</font></td>
							<td align="center" width="5%" bgcolor="#dbdbdb"><font size="-2">Cl</font></td>
							<td align="center" width="5%" bgcolor="#dbdbdb"><font size="-2">CO2</font></td>
							<td align="center" width="5%" bgcolor="#dbdbdb"><font size="-2">GLU</font></td>
							<td align="center" width="5%" bgcolor="#dbdbdb"><font size="-2">BUN</font></td>
							<td align="center" width="5%" bgcolor="#dbdbdb"><font size="-2">Cr</font></td>
							<td align="center" width="5%" bgcolor="#dbdbdb"><font size="-2">AMY</font></td>
							<td align="center" width="5%" bgcolor="#dbdbdb"><font size="-2">Ca</font></td>
							<td align="center" width="5%" bgcolor="#dbdbdb"><font size="-2">P</font></td>
							<td align="center" width="5%" bgcolor="#dbdbdb"><font size="-2">Mg</font></td>
							<td align="center" width="9%" bgcolor="#dbdbdb"><font size="-2">HDL</font></td>
							<td align="center" width="9%" bgcolor="#dbdbdb"><font size="-2">LDL</font></td>
						</tr>
						<tr>
							<td><input type=text name=txtLabDate onBlur="validate_date(this,'Lab Date')" maxlength=10 size=7></td>
							<td align="center"><input type=text name="txtLab2" size=2 maxlength=6 ></td>
							<td align="center"><input type=text name="txtLab1" size=2 maxlength=6 ></td>
							<td align="center"><input type=text name="txtLab3" size=2 maxlength=6 ></td>
							<td align="center"><input type=text name="txtLab4" size=2 maxlength=6 ></td>
							<td align="center"><input type=text name="txtLab5" size=2 maxlength=6 ></td>
							<td align="center"><input type=text name="txtLab6" size=2 maxlength=6 ></td>
							<td align="center"><input type=text name="txtLab7" size=2 maxlength=6 ></td>
							<td align="center"><input type=text name="txtLab8" size=2 maxlength=6 ></td>
							<td align="center"><input type=text name="txtLab10" size=2 maxlength=6 ></td>
							<td align="center"><input type=text name="txtLab11" size=2 maxlength=6 ></td>
							<td align="center"><input type=text name="txtLab12" size=2 maxlength=6 ></td>
							<td align="center"><input type=text name="txtLab35" size=2 maxlength=6 ></td>
							<td align="center"><input type=text name="txtLab36" size=2 maxlength=6 ></td>
						</tr>
						<tr>	<td></td>
							<td colspan="6" align="left"><font face="Arial Black">Hematology</font></td>
							<td colspan="6" align="left"><font face="Arial Black">Liver Function</font></td>
						</tr>
						<tr>	<td></td>
							<td align="center" width="6%" bgcolor="#dbdbdb"><font size="-2">WBC</font></td>
							<td align="center" width="5%" bgcolor="#dbdbdb"><font size="-2">Hgb</font></td>
							<td align="center" width="5%" bgcolor="#dbdbdb"><font size="-2">Hct</font></td>
							<td align="center" width="6%" bgcolor="#dbdbdb"><font size="-2">MCV</font></td>
							<td align="center" width="6%" bgcolor="#dbdbdb"><font size="-2">Plt.</font></td>
							<td align="center" width="10%" bgcolor="#dbdbdb"><font size="-2">ANC</font></td>
							<td align="center" width="6%" bgcolor="#dbdbdb"><font size="-2">BILI</font></td>
							<td align="center" width="6%" bgcolor="#dbdbdb"><font size="-2">AST</font></td>
							<td align="center" width="6%" bgcolor="#dbdbdb"><font size="-2">ALT</font></td>
							<td align="center" width="5%" bgcolor="#dbdbdb"><font size="-2">AP</font></td>
							<td align="center" width="6%" bgcolor="#dbdbdb"><font size="-2">GGT</font></td>
							<td align="center" width="6%" bgcolor="#dbdbdb"><font size="-2">ALB</font></td>
						
						</tr>
						<tr>	<td ></td>
							<td align="center"><input type=text name="txtLab15" size=2 maxlength=6 ></td>
							<td align="center"><input type=text name="txtLab94" size=2 maxlength=6 ></td>
							<td align="center"><input type=text name="txtLab16" size=2 maxlength=6 ></td>
							<td align="center"><input type=text name="txtLab17" size=2 maxlength=6 ></td>
							<td align="center"><input type=text name="txtLab18" size=2 maxlength=6 ></td>
							<td align="center"><input type=text name="txtLab49" size=2 maxlength=6 ></td>
							<td align="center"><input type=text name="txtLab22" size=2 maxlength=6 ></td>
							<td align="center"><input type=text name="txtLab23" size=2 maxlength=6 ></td>
							<td align="center"><input type=text name="txtLab24" size=2 maxlength=6 ></td>
							<td align="center"><input type=text name="txtLab25" size=2 maxlength=6 ></td>
							<td align="center"><input type=text name="txtLab26" size=2 maxlength=6 ></td>
							<td align="center"><input type=text name="txtLab27" size=2 maxlength=6 ></td>
										
						</tr>
						<tr>	<td ></td>
							<td colspan="2" align="left"><font face="Arial Black">Markers</font></td>
							<td colspan="8" align="left"><font face="Arial Black">Antibiotics</font></td>
						</tr>
						<tr>	<td></td>
							<td align="center" width="9%" bgcolor="#dbdbdb"><font size="-2">CRP</font></td>
							<td align="center" width="9%" bgcolor="#dbdbdb"><font size="-2">ESR</font></td>
							<td align="center" width="10%" bgcolor="#dbdbdb"><font size="-2">Vancomycin P/T/R</font></td>
							<td align="center" width="9%" bgcolor="#dbdbdb"><font size="-2">Vancomycin</font></td>
							<td align="center" width="9%" bgcolor="#dbdbdb"><font size="-2">Amikacin P/T/R</font></td>
							<td align="center" width="9%" bgcolor="#dbdbdb"><font size="-2">Amikacin</font></td>
							<td align="center" width="9%" bgcolor="#dbdbdb"><font size="-2">Tobramycin P/T/R</font></td>
							<td align="center" width="9%" bgcolor="#dbdbdb"><font size="-2">Tobramycin</font></td>
							<td align="center" width="9%" bgcolor="#dbdbdb"><font size="-2">Gentamicin P/T/R</font></td>
							<td align="center" width="9%" bgcolor="#dbdbdb"><font size="-2">Gentamicin</font></td>
							
						</tr>
						<tr>	<td></td>
							<td align="center"><input type=text name="txtLab152" size=5 maxlength=16 ></td>
							<td align="center"><input type=text name="txtLab155" size=5 maxlength=16 ID="Text2"></td>
							<td align="center"><input type=text name="txtLab150" size=5 maxlength=16 ></td>
							<td align="center"><input type=text name="txtLab151" size=5 maxlength=16 ></td>
							<td align="center"><input type=text name="txtLab153" size=5 maxlength=16 ></td>
							<td align="center"><input type=text name="txtLab154" size=5 maxlength=16 ></td>
							<td align="center"><input type=text name="txtLab156" size=5 maxlength=16 ID="Text3"></td>
							<td align="center"><input type=text name="txtLab157" size=5 maxlength=16 ID="Text4"></td>
							<td align="center"><input type=text name="txtLab158" size=5 maxlength=16 ID="Text5"></td>
							<td align="center"><input type=text name="txtLab159" size=5 maxlength=16 ID="Text6"></td>
							
						</tr>
						
						<tr>	<td ></td>
							<td colspan="11" align="left"><font face="Arial Black">Virology</font></td>
							<td colspan="6" align="left"><font face="Arial Black">Immunology</font></td>
						</tr>

						<tr>	<td></td>
							<td align="center" width="10%" bgcolor="#dbdbdb"><font size="-2">CMV PCR</font></td>
							<td align="center" width="10%" bgcolor="#dbdbdb"><font size="-2">CMV Pos Cells/Slide</font></td>
							<td align="center" width="9%" bgcolor="#dbdbdb"><font size="-2">PCR BK Urine</font></td>
							<td align="center" width="9%" bgcolor="#dbdbdb"><font size="-2">PCR BK Serum</font></td>
							<td align="center" width="10%" bgcolor="#dbdbdb"><font size="-2">HBVsAb Titer</font></td>
							<td align="center" width="9%" bgcolor="#dbdbdb"><font size="-2">HBV PCR</font></td>
							<td align="center" width="9%" bgcolor="#dbdbdb"><font size="-2">HBV DNA</font></td>
							<td align="center" width="9%" bgcolor="#dbdbdb"><font size="-2">HBVsAg</font></td>
							<td align="center" width="9%" bgcolor="#dbdbdb"><font size="-2">HBVeAb</font></td>
							<td align="center" width="9%" bgcolor="#dbdbdb"><font size="-2">HBVeAg</font></td>
							<td align="center" width="9%" bgcolor="#dbdbdb"><font size="-2">HCV PCR</font></td>
							<td align="center" width="10%" bgcolor="#dbdbdb"><font size="-2">Cylex</font></td>
							<td align="center" width="10%" bgcolor="#dbdbdb"><font size="-2">Sirol</font></td>
							<td align="center" width="10%" bgcolor="#dbdbdb"><font size="-2">CSA</font></td>
							<td align="center" width="10%" bgcolor="#dbdbdb"><font size="-2">Tacro</font></td>
							<td align="center" width="10%" bgcolor="#dbdbdb"><font size="-2">MMF</font></td>
							<td align="center" width="9%" bgcolor="#dbdbdb"><font size="-2">Leflunomide</font></td>
						</tr>
						
						<tr>	<td ></td>
							<td align="center"><input type=text name="txtLab42" size=5 maxlength=60 ></td>
							<td align="center"><input type=text name="txtLab115" size=5 maxlength=60 ></td>
							<td align="center"><input type=text name="txtLab43" size=5 maxlength=60 ></td>
							<td align="center"><input type=text name="txtLab44" size=5 maxlength=60 ></td>
							<td align="center"><input type=text name="txtLab109" size=5 maxlength=60 ></td>
							<td align="center"><input type=text name="txtLab113" size=5 maxlength=60 ></td>
							<td align="center"><input type=text name="txtLab110" size=5 maxlength=60 ></td>
							<td align="center"><input type=text name="txtLab60" size=5 maxlength=60 ></td>
							<td align="center"><input type=text name="txtLab111" size=5 maxlength=60 ></td>
							<td align="center"><input type=text name="txtLab112" size=5 maxlength=60 ></td>
							<td align="center"><input type=text name="txtLab148" size=5 maxlength=60 ></td>
							<td align="center"><input type=text name="txtLab46" size=5 maxlength=6 ID="Text1"></td>
							<td align="center"><input type=text name="txtLab37" size=5 maxlength=6 ></td>
							<td align="center"><input type=text name="txtLab38" size=5 maxlength=6 ></td>
							<td align="center"><input type=text name="txtLab39" size=5 maxlength=6 ></td>
							<td align="center"><input type=text name="txtLab40" size=5 maxlength=6 ></td>
							<td align="center"><input type=text name="txtLab45" size=5 maxlength=6 ></td>
							
						</tr>
						
					
					</table>
	<br>
		<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>	<td><input type=submit name=btnSubmit value="Save"></form></td></tr>
						<tr>
							<td><form action="labValueOther.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
									<input type=submit name=btnSubmit value="Other Labs"></form></td>
							
						</tr>
					</table>
					<br>


				<%	'Close and dereference database objects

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

