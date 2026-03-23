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

					%>

				<tr>
				
				<td valign="top" width="597">
				
				<table border="0" cellpadding="0" cellspacing="0" width="100%" bgcolor="#dbdbdb" ID="Table3">
						<tr align="right">
						<td align="left" >
							<Font color="#191995"  size=3>
								<b>RECIPIENT</b></Font></td>
							
							</tr>
					</table>
				
					<br><font face="Arial Black">PRE-TRANSPLANT EVALUATION PHASE</font>
					<hr>
		<table border=0 cellpadding="0" cellspacing="0" width="100%">

						
						<tr><form target="report" action="ListCompliantPreTxEdu.asp" method=post name=frmDisplay ID="Form2">
							<td ><font face="Arial Black">Patient Education/Handouts completed</font></td>
							<td colspan="2">between: date<input type=text name=txtStart size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text1">
							and <input type=text name=txtEnd size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text2"></td>

							<td></form></td>
						</tr>
					<tr><form target="report" action="listCompliantSocialWork.asp" method=post name=frmDisplay ID="Form3">
							<td ><font face="Arial Black">Psychosocial Evaluation assessed</font></td>
							<td colspan="2">between: date<input type=text name=txtStart size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text3">
							and <input type=text name=txtEnd size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text4"></td>

							<td></form></td>
						</tr>
						

						<tr><form target="report" action="listCompliantSelectionCriteria.asp" method=post name=frmDisplay>
							<td ><font face="Arial Black">Patient Selection Criteria Handout signed</font></td>
							<td  align="center" colspan="2">between: date<input type=text name=txtStart size=9 onBlur="validate_date(this,'Date')" maxlength=10>
							and <input type=text name=txtEnd size=9 onBlur="validate_date(this,'Date')" maxlength=10></td>
							<td></form></td>
						</tr>
						<tr><form target="report" action="listCompliantInformedConsent.asp" method=post name=frmDisplay>
							<td ><font face="Arial Black">Recipient Informed Consent signed</font></td>
							<td colspan="2" align="center">between: date<input type=text name=txtStart size=9 onBlur="validate_date(this,'Date')" maxlength=10>
							and <input type=text name=txtEnd size=9 onBlur="validate_date(this,'Date')" maxlength=10></td>

							<td></form></td>
						</tr>


						
						
						<tr><form target="report" action="listCompliantDialysisCenter.asp" method=post name=frmDisplay>
							<td ><font face="Arial Black">Dialysis Center notified of Selection Criteria</font></td>
							<td colspan="2" align="center">between: date<input type=text name=txtStart size=9 onBlur="validate_date(this,'Date')" maxlength=10>
							and <input type=text name=txtEnd size=9 onBlur="validate_date(this,'Date')" maxlength=10></td>

							<td></form></td>
						</tr>
						<tr><form target="report" action="listCompliantABODraws.asp" method=post name=frmDisplay ID="Form17">
							<td ><font face="Arial Black">Two ABOs drawn</font></td>
							<td colspan="2" align="center">between: date<input type=text name=txtStart size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text33">
							and <input type=text name=txtEnd size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text34"></td>

							<td></form></td>
						</tr>
						<tr><td width="45%"></td>
							<td width="35%"></td>
							<td width="25%"></td>
							<td ></td>
						</tr>

					</table>
					
					<br>
					<br><font face="Arial Black">LISTING PROCEDURES</font>
					<hr>
		<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table1">

						
						<tr><form target="report" action="listCompliantlistingABOChecks.asp" method=post name=frmDisplay ID="Form1">
							<td ><font face="Arial Black">ABO checked by two person at listing</font></td>
							<td colspan="2">listed between: date<input type=text name=txtStart size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text5">
							and <input type=text name=txtEnd size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text6"></td>

							<td><input type=submit name=btnSubmit value="View"></form></td>
						</tr>
					<tr><form target="report" action="listCompliantListed.asp" method=post name=frmDisplay ID="Form4">
							<td ><font face="Arial Black">List of Patients Added to Waitlist</font></td>
							<td colspan="2">listed between: date<input type=text name=txtStart size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text7">
							and <input type=text name=txtEnd size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text8"></td>

							<td><input type=submit name=btnSubmit value="View"></form></td>
						</tr>
						

						<tr><form target="report" action="listCompliantRemoved.asp" method=post name=frmDisplay ID="Form5">
							<td ><font face="Arial Black">List of Patients Removed from Waitlist other reason than tx</font></td>
							<td  align="center" colspan="2">removed from: date<input type=text name=txtStart size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text9">
							and <input type=text name=txtEnd size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text10"></td>
							<td><input type=submit name=btnSubmit value="View"></form></td>
						</tr>
												
						<tr><td width="45%"></td>
							<td width="35%"></td>
							<td width="25%"></td>
							<td ></td>
						</tr>

					</table>
					<br>
					<br><font face="Arial Black">TRANSPLANT PHASE</font>
					<hr>
		<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table4">

						<tr><form target="report" action="listCompliantSurgeonTalk.asp" method=post name=frmDisplay>
							<td ><font face="Arial Black">Surgeon Talk performed</font></td>
							<td  align="center" colspan="2">transplants between: date<input type=text name=txtStart size=9 onBlur="validate_date(this,'Date')" maxlength=10>
							and <input type=text name=txtEnd size=9 onBlur="validate_date(this,'Date')" maxlength=10></td>
							<td><input type=submit name=btnSubmit value="View"></form></td>
						</tr>


						<tr><form target="report" action="ListCompliantTxABOChecks.asp" method=post name=frmDisplay ID="Form7">
							<td ><font face="Arial Black">ABO and Crossmatch verified by two person prior to transplant</font></td>
							<td colspan="2">between: date<input type=text name=txtStart size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text13">
							and <input type=text name=txtEnd size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text14"></td>

							<td></form></td>
						</tr>
					<tr><form target="report" action="listCompliantDischargeEdu.asp" method=post name=frmDisplay ID="Form8">
							<td ><font face="Arial Black">Multi-disciplinary Education with documentation at discharge</font></td>
							<td colspan="2">between: date<input type=text name=txtStart size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text15">
							and <input type=text name=txtEnd size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text16"></td>

							<td></form></td>
						</tr>
						
						<tr><form target="report" action="listCompliantUNOSTxRemoval.asp" method=post name=frmDisplay ID="Form10">
							<td ><font face="Arial Black">Recipient Removed from UNOS Waitlist with 24h of transplant</font></td>
							<td colspan="2" align="center">between: date<input type=text name=txtStart size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text19">
							and <input type=text name=txtEnd size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text20"></td>

							<td></form></td>
						</tr>
						<tr><form target="report" action="listCompliantUNOSDeathRemoval.asp" method=post name=frmDisplay ID="Form9">
							<td ><font face="Arial Black">Recipient Removed from UNOS Waitlist with 24h of death</font></td>
							<td colspan="2" align="center">between: date<input type=text name=txtStart size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text17">
							and <input type=text name=txtEnd size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text18"></td>

							<td></form></td>
						</tr>

						
						<tr><td width="45%"></td>
							<td width="35%"></td>
							<td width="25%"></td>
							<td ></td>
						</tr>

					</table>
					<br>
					<br><font face="Arial Black">POST-TRANSPLANT PHASE</font>
					<hr>
		<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table5">

						
						<tr><form target="report" action="ListCompliantCheckoutEdu.asp" method=post name=frmDisplay ID="Form6">
							<td ><font face="Arial Black">Patient Education completed when checkout from clinic</font></td>
							<td colspan="2">between: date<input type=text name=txtStart size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text11">
							and <input type=text name=txtEnd size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text12"></td>

							<td></form></td>
						</tr>
											
						<tr><td width="45%"></td>
							<td width="35%"></td>
							<td width="25%"></td>
							<td ></td>
						</tr>

					</table>
				<br>	
				<br>	
		<table border="0" cellpadding="0" cellspacing="0" width="100%" bgcolor="#dbdbdb" ID="Table2">
						<tr align="right">
						<td align="left" >
							<Font color="#191995"  size=3>
								<b>DONOR</b></Font></td>
							
							</tr>
					</table>
		<br><font face="Arial Black">EVALUATION PHASE</font>
				<hr>			
		<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table6">

						
						<tr><form target="report" action="ListCompliantPreTxEdu.asp" method=post name=frmDisplay ID="Form11">
							<td ><font face="Arial Black">Patient Education/Handouts completed</font></td>
							<td colspan="2">between: date<input type=text name=txtStart size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text21">
							and <input type=text name=txtEnd size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text22"></td>

							<td></form></td>
						</tr>
					<tr><form target="report" action="listCompliantSocialWork.asp" method=post name=frmDisplay ID="Form12">
							<td ><font face="Arial Black">Living Donor Advocate acknowledgement signed</font></td>
							<td colspan="2">between: date<input type=text name=txtStart size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text23">
							and <input type=text name=txtEnd size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text24"></td>

							<td></form></td>
						</tr>
						

						<tr><form target="report" action="listCompliantInformedConsent.asp" method=post name=frmDisplay ID="Form13">
							<td ><font face="Arial Black">Living Donor Informed Consent signed</font></td>
							<td  align="center" colspan="2">between: date<input type=text name=txtStart size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text25">
							and <input type=text name=txtEnd size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text26"></td>
							<td></form></td>
						</tr>
						<tr><form target="report" action="listCompliantSurgeonTalk.asp" method=post name=frmDisplay ID="Form14">
							<td ><font face="Arial Black">Surgeon Talk performed</font></td>
							<td  align="center" colspan="2">between: date<input type=text name=txtStart size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text27">
							and <input type=text name=txtEnd size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text28"></td>
							<td></form></td>
						</tr>
						
						<tr><td width="45%"></td>
							<td width="35%"></td>
							<td width="25%"></td>
							<td ></td>
						</tr>

					</table>
					<br>
					<br><font face="Arial Black">PROCUREMENT PHASE</font>
					<hr>
		<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table7">

						
						<tr><form target="report" action="ListCompliantTxABOChecks.asp" method=post name=frmDisplay ID="Form15">
							<td ><font face="Arial Black">Crossmatch verified by surgeon prior to transplant</font></td>
							<td colspan="2">between: date<input type=text name=txtStart size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text29">
							and <input type=text name=txtEnd size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text30"></td>

							<td></form></td>
						</tr>
						<tr><form target="report" action="listCompliantDischargeEdu.asp" method=post name=frmDisplay ID="Form16">
							<td ><font face="Arial Black">In-Patient Education completed</font></td>
							<td colspan="2">between: date<input type=text name=txtStart size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text31">
							and <input type=text name=txtEnd size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text32"></td>

							<td></form></td>
						</tr>
											
						<tr><td width="45%"></td>
							<td width="35%"></td>
							<td width="25%"></td>
							<td ></td>
						</tr>

					</table>			
		<%
					

					oConn.Close
					Set oConn = Nothing%>
					</td>
			</tr>
		</table>
	</body>

</html>

