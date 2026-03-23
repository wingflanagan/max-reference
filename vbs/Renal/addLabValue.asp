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
				<tr>
					
				<td valign="top" width="597">

					<table border="0" cellpadding="0" cellspacing="0" width="100%" bgcolor="#dbdbdb" >
						<tr align="right">
						<td align="left" width="45%">
							<Font color="#191995"  size=3>
								<b><%=objRS2("LastName")%>, <%=objRS2("FirstName")%></b></Font></td>
							<td align="left" width="15%">
							<Font color="#191995"  size=3>
								<b><%If objRS2("RenalPatient")=True then response.Write "Renal Patient"%></b></Font></td>
							<td align="right" width="40%">
							<Font color="#191995"  size=3>
								<b>U<%=objRS2("HospitalNum")%>  DOB: <%=objRS2("DOB")%></b></Font></td>
							</tr>
					</table>

					<hr>
					

					<Table border=1 cellpadding="0" cellspacing="0" width="100%">
						<tr><td ></td>
							<td colspan="15" align="left"><font face="Arial Black">Chemistry</font></td>
							<td colspan="5" align="left"><font face="Arial Black">Hematology</font></td>
							
						</tr>
						<tr>
							<td width="12%" bgcolor="#dbdbdb"><font size="-2">Date</font></td>
							<td align="center" width="8%" bgcolor="#dbdbdb"><font size="-2">Na</font></td>
							<td align="center" width="8%" bgcolor="#dbdbdb"><font size="-2">K</font></td>
							<td align="center" width="8%" bgcolor="#dbdbdb"><font size="-2">Cl</font></td>
							<td align="center" width="8%" bgcolor="#dbdbdb"><font size="-2">CO2</font></td>
							<td align="center" width="8%" bgcolor="#dbdbdb"><font size="-2">Ca</font></td>
							<td align="center" width="8%" bgcolor="#dbdbdb"><font size="-2">Mg</font></td>
							<td align="center" width="8%" bgcolor="#dbdbdb"><font size="-2">HCO3</font></td>
							<td align="center" width="8%" bgcolor="#dbdbdb"><font size="-2">Uric Acid</font></td>
							<td align="center" width="8%" bgcolor="#dbdbdb"><font size="-2">Cr</font></td>
							<td align="center" width="8%" bgcolor="#dbdbdb"><font size="-2">BUN</font></td>
							<td align="center" width="8%" bgcolor="#dbdbdb"><font size="-2">Gluc</font></td>
							<td align="center" width="8%" bgcolor="#dbdbdb"><font size="-2">ALB</font></td>
							<td align="center" width="8%" bgcolor="#dbdbdb"><font size="-2">P</font></td>
							<td align="center" width="8%" bgcolor="#dbdbdb"><font size="-2">Ca/P04</font></td>
							<td align="center" width="8%" bgcolor="#dbdbdb"><font size="-2">GFR</font></td>
							<td align="center"  bgcolor="#dbdbdb"><font size="-2">WBC</font></td>
							<td align="center"  bgcolor="#dbdbdb"><font size="-2">RBC</font></td>
							<td align="center"  bgcolor="#dbdbdb"><font size="-2">Hct</font></td>
							<td align="center"  bgcolor="#dbdbdb"><font size="-2">Hb</font></td>
							<td align="center"  bgcolor="#dbdbdb"><font size="-2">PLT</font></td>
							
						</tr>
						<tr><form action="labs.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
									<input type="hidden" name="Action" value="Add">
							<td><input style="font-size: 7pt" type=text name=txtLabDate onBlur="validate_date(this,'Lab Date')" maxlength=10 size=8></td>
							
							<td align="center"><input style="font-size: 7pt" type=text name="txtLab2" size=2 ></td>
							<td align="center"><input style="font-size: 7pt" type=text name="txtLab1" size=2  ></td>
							<td align="center"><input style="font-size: 7pt" type=text name="txtLab3" size=2  ></td>
							<td align="center"><input style="font-size: 7pt" type=text name="txtLab4" size=2  ></td>
							<td align="center"><input style="font-size: 7pt" type=text name="txtLab10" size=2  ></td>
							<td align="center"><input style="font-size: 7pt" type=text name="txtLab12" size=2  ></td>
							<td align="center"><input style="font-size: 7pt" type=text name="txtLab98" size=2  ></td>
							<td align="center"><input style="font-size: 7pt" type=text name="txtLab9" size=2  ></td>
							<td align="center"><input style="font-size: 7pt" type=text name="txtLab7" size=2  ></td>
							<td align="center"><input style="font-size: 7pt" type=text name="txtLab6" size=2  ></td>
							<td align="center"><input style="font-size: 7pt" type=text name="txtLab5" size=2  ></td>
							<td align="center"><input style="font-size: 7pt" type=text name="txtLab27" size=2 ></td>
							<td align="center"><input style="font-size: 7pt" type=text name="txtLab11" size=2  ></td>
							<td align="center"><input style="font-size: 7pt" type=text name="txtLab169" size=2  ></td>
							<td align="center"><input style="font-size: 7pt" type=text name="txtLab48" size=2  ></td>
							
							<td align="center"><input style="font-size: 7pt" type=text name="txtLab15" size=2  ></td>
							<td align="center"><input style="font-size: 7pt" type=text name="txtLab100" size=2  ></td>
							<td align="center"><input style="font-size: 7pt" type=text name="txtLab16" size=2 ></td>
							<td align="center"><input style="font-size: 7pt" type=text name="txtLab94" size=2  ></td>
							<td align="center"><input style="font-size: 7pt" type=text name="txtLab18" size=2  ></td>
																					
						</tr>
						<tr><td></td>
							<td colspan="7" align="left"><font face="Arial Black"></font></td>
							<td colspan="3" align="left"><font face="Arial Black">Aldosterone</font></td>
							<td colspan="4" align="left"><font face="Arial Black">Vitamin D</font></td>
							<td colspan="4" align="left"><font face="Arial Black">Lipids</font></td>
							
						</tr>
						<tr>
							<td></td>
							<td align="center"  bgcolor="#dbdbdb"><font size="-2">TSH</font></td>
							<td align="center"  bgcolor="#dbdbdb"><font size="-2">T3</font></td>
							<td align="center"  bgcolor="#dbdbdb"><font size="-2">T3 Free</font></td>
							<td align="center"  bgcolor="#dbdbdb"><font size="-2">T4</font></td>
							<td align="center"  bgcolor="#dbdbdb"><font size="-2">T4 Free</font></td>
							<td align="center"  bgcolor="#dbdbdb"><font size="-2">Hb A1C</font></td>
							<td align="center"  bgcolor="#dbdbdb"><font size="-2">PTH</font></td>
							<td align="center"  bgcolor="#dbdbdb"><font size="-2">Aldost</font></td>
							<td align="center"  bgcolor="#dbdbdb"><font size="-2">Renin</font></td>
							<td align="center"  bgcolor="#dbdbdb"><font size="-2">ARR</font></td>
							<td align="center" bgcolor="#dbdbdb"><font size="-2">VitD(25)tot</font></td>
							<td align="center"  bgcolor="#dbdbdb"><font size="-2">VitD2</font></td>
							<td align="center"  bgcolor="#dbdbdb"><font size="-2">VitD3</font></td>
							<td align="center"  bgcolor="#dbdbdb"><font size="-2">VitD(1,25-dihy)</font></td>
							<td align="center"  bgcolor="#dbdbdb"><font size="-2">CHOL</font></td>
							<td align="center"  bgcolor="#dbdbdb"><font size="-2">TRIG</font></td>
							<td align="center"  bgcolor="#dbdbdb"><font size="-2">HDL</font></td>
							<td align="center"  bgcolor="#dbdbdb"><font size="-2">LDL</font></td>
							
						</tr>
						<tr>	<td></td>
							
							<td align="center"><input style="font-size: 7pt" type=text name="txtLab82" size=2  ></td>
							<td align="center"><input style="font-size: 7pt" type=text name="txtLab79" size=2 ></td>
							<td align="center"><input style="font-size: 7pt" type=text name="txtLab139" size=2 ></td>
							<td align="center"><input style="font-size: 7pt" type=text name="txtLab81" size=2  ></td>
							<td align="center"><input style="font-size: 7pt" type=text name="txtLab118" size=2  ></td>
							<td align="center"><input style="font-size: 7pt" type=text name="txtLab119" size=2 ></td>
							<td align="center"><input style="font-size: 7pt" type=text name="txtLab74" size=2  ></td>
							<td align="center"><input style="font-size: 7pt" type=text name="txtLab101" size=2  ></td>
							<td align="center"><input style="font-size: 7pt" type=text name="txtLab102" size=2  ></td>
							<td align="center"><input style="font-size: 7pt" type=text name="txtLab103" size=2  ></td>
							<td align="center"><input style="font-size: 7pt" type=text name="txtLab104" size=2  ></td>
							<td align="center"><input style="font-size: 7pt" type=text name="txtLab105" size=2  ></td>
							<td align="center"><input style="font-size: 7pt" type=text name="txtLab106" size=2  ></td>
							<td align="center"><input style="font-size: 7pt" type=text name="txtLab107" size=2  ></td>
							<td align="center"><input style="font-size: 7pt" type=text name="txtLab13" size=2  ></td>
							<td align="center"><input style="font-size: 7pt" type=text name="txtLab14" size=2  ></td>
							<td align="center"><input style="font-size: 7pt" type=text name="txtLab35" size=2  ></td>
							<td align="center"><input style="font-size: 7pt" type=text name="txtLab36" size=2 ></td>
							
						</tr>
						<tr><td></td>
							<td colspan="6" align="left"><font face="Arial Black">Adequacy</font></td>
							<td colspan="4" align="left"><font face="Arial Black">Other Labs</font></td>
							
							
						</tr>
						<tr>
							<td></td>
							<td align="center"  bgcolor="#dbdbdb"><font size="-2">eKt/V</font></td>
							<td align="center"  bgcolor="#dbdbdb"><font size="-2">PCRn</font></td>
							<td align="center"  bgcolor="#dbdbdb"><font size="-2">Pre BUN</font></td>
							<td align="center"  bgcolor="#dbdbdb"><font size="-2">Post BUN</font></td>
							<td align="center"  bgcolor="#dbdbdb"><font size="-2">spKt/V</font></td>
							<td align="center"  bgcolor="#dbdbdb"><font size="-2">URR</font></td>
							<td align="center"  bgcolor="#dbdbdb"><font size="-2">Ferritin</font></td>
							<td align="center"  bgcolor="#dbdbdb"><font size="-2">Sat%</font></td>
							<td align="center"  bgcolor="#dbdbdb"><font size="-2">Aluminum</font></td>
							<td align="center"  bgcolor="#dbdbdb"><font size="-2">HBsAg</font></td>
							
							
						</tr>
						<tr>	<td></td>
							
							<td align="center"><input style="font-size: 7pt" type=text name="txtLab170" size=2  ></td>
							<td align="center"><input style="font-size: 7pt" type=text name="txtLab171" size=2 ></td>
							<td align="center"><input style="font-size: 7pt" type=text name="txtLab173" size=2 ></td>
							<td align="center"><input style="font-size: 7pt" type=text name="txtLab172" size=2  ></td>
							<td align="center"><input style="font-size: 7pt" type=text name="txtLab174" size=2  ></td>
							<td align="center"><input style="font-size: 7pt" type=text name="txtLab175" size=2 ></td>
							<td align="center"><input style="font-size: 7pt" type=text name="txtLab54" size=2  ></td>
							<td align="center"><input style="font-size: 7pt" type=text name="txtLab53" size=2  ></td>
							<td align="center"><input style="font-size: 7pt" type=text name="txtLab168" size=2  ></td>
							<td align="center"><input style="font-size: 7pt" type=text name="txtLab60" size=5  ></td>
						
							
						</tr>
						<tr><td><input type=submit name=btnSubmit value="Save"></td>
							<td colspan="20" align="left"><font face="Arial Black">Urine</font></td>
						
						</tr>
						<tr>
							<td ><font size="-2"></font></td>
							<td align="center"  bgcolor="#dbdbdb"><font size="-2">Metanephrine</font></td>
							<td align="center"  bgcolor="#dbdbdb"><font size="-2">VMA</font></td>
							<td align="center"  bgcolor="#dbdbdb"><font size="-2">Catecholamine</font></td>
							<td align="center"  bgcolor="#dbdbdb"><font size="-2">Catechol Interv</font></td>
							<td align="center"  bgcolor="#dbdbdb"><font size="-2">Epinephrine</font></td>
							<td align="center"  bgcolor="#dbdbdb"><font size="-2">Ca/24h</font></td>
							<td align="center"  bgcolor="#dbdbdb"><font size="-2">Uric Acid/24h</font><vtd>
							<td align="center"  bgcolor="#dbdbdb"><font size="-2">Citrate/24h</font></td>
							<td align="center"  bgcolor="#dbdbdb"><font size="-2">Cr/24h</font></td>
							<td align="center"  bgcolor="#dbdbdb"><font size="-2">Cr Clear</font></td>
							<td align="center"  bgcolor="#dbdbdb"><font size="-2">Protein</font></td>
							<td align="center"  bgcolor="#dbdbdb"><font size="-2">Na/24h</font></td>
							<td align="center"  bgcolor="#dbdbdb"><font size="-2">Oxalate/24h</font></td>
							<td align="center"  bgcolor="#dbdbdb"><font size="-2">ALB/Cr</font></td>
							<td align="center"  bgcolor="#dbdbdb"><font size="-2">WBC</font></td>
							<td align="center"  bgcolor="#dbdbdb"><font size="-2">RBC</font></td>
							<td align="center"  bgcolor="#dbdbdb"><font size="-2">Bacteria</font></td>
							<td align="center"  bgcolor="#dbdbdb"><font size="-2">Epith</font></td>
							<td align="center"  bgcolor="#dbdbdb"><font size="-2">Cast</font></td>
							<td align="center"  bgcolor="#dbdbdb"><font size="-2">Crystal</font></td>
							
						</tr>
						<tr>	<td></td>
							<td align="center"><input style="font-size: 7pt" type=text name="txtLab135" size=2 ></td>
							<td align="center"><input style="font-size: 7pt" type=text name="txtLab136" size=2 ></td>
							<td align="center"><input style="font-size: 7pt" type=text name="txtLab120" size=2 ></td>
							<td align="center"><input style="font-size: 7pt" type=text name="txtLab121" size=2 ></td>
							<td align="center"><input style="font-size: 7pt" type=text name="txtLab122" size=2 ></td>
							<td align="center"><input style="font-size: 7pt" type=text name="txtLab123" size=2 ></td>
							<td align="center"><input style="font-size: 7pt" type=text name="txtLab124" size=2 ></td>
							<td align="center"><input style="font-size: 7pt" type=text name="txtLab125" size=2 ></td>
							<td align="center"><input style="font-size: 7pt" type=text name="txtLab126" size=2 ></td>
							<td align="center"><input style="font-size: 7pt" type=text name="txtLab29" size=2 ></td>
							<td align="center"><input style="font-size: 7pt" type=text name="txtLab85" size=2 ></td>
							<td align="center"><input style="font-size: 7pt" type=text name="txtLab127" size=2  ></td>
							<td align="center"><input style="font-size: 7pt" type=text name="txtLab128" size=2 ></td>
							<td align="center"><input style="font-size: 7pt" type=text name="txtLab108" size=2  ></td>
							<td align="center"><input style="font-size: 7pt" type=text name="txtLab129" size=2  ></td>
							<td align="center"><input style="font-size: 7pt" type=text name="txtLab130" size=2 ></td>
							<td align="center"><input style="font-size: 7pt" type=text name="txtLab131" size=2  ></td>
							<td align="center"><input style="font-size: 7pt" type=text name="txtLab132" size=2  ></td>
							<td align="center"><input style="font-size: 7pt" type=text name="txtLab133" size=2 ></td>
							<td align="center"><input style="font-size: 7pt" type=text name="txtLab134" size=2 ></td>
																
						</form>
							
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

