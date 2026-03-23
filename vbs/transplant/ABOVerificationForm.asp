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
					Dim oRSA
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
					Dim adCmdText
					Dim blnCriticalError
					Dim blnFirstParameter
					Dim adCmdStoredProc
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


									
										
					'Verify user access rights
					Dim UserRS
					Dim FullAccess
					Set UserRS=Server.CreateObject("ADODB.recordset")
					Set UserRS = oConn.Execute("SELECT * FROM Users WHERE UserLogin = '" &Session("user_id")& "'")

					FullAccess= UserRS("FullAccess")
					
					Dim UserRS1
					Set UserRS1=Server.CreateObject("ADODB.recordset")
					Set UserRS1 = oConn.Execute("SELECT * FROM Employees WHERE EmployeeLogin = '" &Session("user_id")& "'")


					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1
					
					
	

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
					
					
					%>
					
					<center><font face="calibri" ><b>VERIFICATION OF DONOR ORGAN & RECIPIENT ABO AND VITAL DATA
					<br><font face="calibri " size="-1">PRE-TRANSPLANT VERIFICATION OF ABO AND OTHER VITAL DATA PRIOR TO INDUCTION</b></font>
					</center>
					
				
					
						
					<form action=ABOVerificationForm.asp?ID=<%=Request.QueryString ("ID")%> method=post name=frmDisplay>
					<input type=hidden name=Action value=Update>
					<p>
					
					<table border=2 cellpadding="0" cellspacing="0" width="100%">
					<tr>
					    <td>
					        <table border="1" cellpadding="0" cellspacing="0" width="100%" style="border-collapse:collapse;">
					        <tr><td colspan="2"><font size="-1">RECIPIENT NAME: <%=objRS("Firstname")&" "&objRS("Middlename")&" "&objRS("Lastname")%><br></td>
					            <td><font size="-1">RECIPIENT UWMC#: <%=objRS("HospitalNum")%><br></td>
					        </tr>
					        <tr><td><font size="-1">RECIPIENT ABO BLOOD TYPE: <input style="border:none" type=text onBlur="getRecABO()" NAME="" size=5 ID="txt_recABO" ></td>
					            <td><font size="-1">DONOR ABO BLOOD TYPE: <input style="border:none" type=text onBlur="getDonorABO()"  NAME="" size=4 ID="txt_donorABO"><br><i>(Subtype, if applicable)</i></td>
					            <td><font size="-1">DONOR UNOS ID: <input style="border:none" type=text onBlur="getDonorID()" NAME="" size=10 ID="txt_donorID" ></td>
					        </tr>
					        <tr><td colspan="2" rowspan="2"><font size="-1">ORGAN & LATERALITY <i>(if applicable)</i>:
					                <table>
					                <tr><td><font size="-2"><input type=checkbox name="ckd_name[]">Right Kidney<br><input type=checkbox name="ckd_name[]">Left Kidney<br><input type=checkbox name="ckd_name[]">Enbloc Kidneys</td>
					                    <td><font size="-2"><input type=checkbox name="ckd_name[]">Right Partial Liver<br><input type=checkbox name="ckd_name[]">Left Partial Liver<br><input type=checkbox name="ckd_name[]">Whole Liver</td>
					                    <td><font size="-2"><input type=checkbox name="ckd_name[]">Right Lung<br><input type=checkbox name="ckd_name[]">Left Lung<br><input type=checkbox name="ckd_name[]">Bilateral Lung</td>
					                    <td><font size="-2"><input type=checkbox name="ckd_name[]">Heart<br><input type=checkbox name="ckd_name[]">Pancreas<br><input type=checkbox name="ckd_name[]" >Small Bowel</td>
					                    <td><font size="-2"><input type=checkbox name="ckd_name[]">VCA<br><input type=checkbox name="ckd_name[]" >Vessels<br><br></td>
					                </tr>
					                
					                </table>
					        </td>
					            <td ><font size="-2">DONOR TYPE: <input type=checkbox >Living  <input type=checkbox >Deceased</td>
					        </tr>
					        <tr>
					            <td><font size="-2">DONOR AND RECIPIENT BLOOD TYPE ARE:<br><input type=checkbox onBlur="getCompatible()" ID="ckd_compatible" >Compatible <input type=checkbox  onBlur="getInCompatible()" ID="ckd_incompatible">Intended Incompatible</td>
					        </tr>
					       </table>
					    </td>
					</tr>
					<tr>
					    <td ><b>We have verified the above and confirmed the donor and recipient identities, blood type, and vital data.</b></td>
					</tr>
					
					<tr>
					    <td ><b>The correct donor organ has been identified for the correct intended recipient.</b></td>
					</tr>
					<tr><td>
					     <table border="1" cellpadding="0" cellspacing="0" width="100%" style="border-collapse:collapse;">
					   <tr><td >Circulating RN <b>Signature:</td>
					            <td rowspan="2">Date and Time / <b><i>SCOAP 1 Time</b></i><br><br><br></td>
					         </tr>
					         <tr><td>Circulating RN <b>Printed Name: <input style="border:none" type=text  NAME="" size=30 ></td>
					           
					         </tr>
					         
					        <tr bgcolor="#dbdbdb"><td>Surgeon <b>Signature:</td>
					            <td rowspan="2">Date and Time / <b><i>SCOAP 1 Time</b></i><br><br><br></td>
					         </tr>
					         <tr bgcolor="#dbdbdb"><td>Surgeon <b>Printed Name: <input style="border:none" type=text onBlur="getSurgeonName()" ID="txt_surgeon" NAME="" size=30 ></td>
					           
					         </tr>   
					     </table>          
					</td></tr>    
					</table>
					<center>
					<font face="calibri" size="-1"><b>AFTER ORGAN ARRIVAL IN OR AND PRIOR TO IMPLANTATION</b></font>
					</center>
					<table border=2 cellpadding="0" cellspacing="0" width="100%">
					<tr><td><b>ORGAN RECEIPT in Recipient OR at _<input style="border:none" type=text  NAME="" size=10 > o'clock on __<input style="border:none" type=text  NAME="" size=10 >Date</b></td></tr>
					<tr>
					    <td>
					        <table border="1" cellpadding="0" cellspacing="0" width="100%" style="border-collapse:collapse;">
					        <tr><td colspan="2"><font size="-1"><b>I HAVE VERIFIED RECIPIENT NAME: </b><%=objRS("Firstname")&" "&objRS("Middlename")&" "&objRS("Lastname")%></td>
					         
					        </tr>
					        <tr>
					            <td ><font size="-1"><b>I HAVE VERIFIED RECIPIENT UWMC#: </b><%=objRS("HospitalNum")%></td>
					            <td><font size="-1"><b>I HAVE VERIFIED RECIPIENT ABO BLOOD TYPE: </b><input style="border:none" ID="txt2_recABO" type=text  NAME="" size=5 ></td>
					        </tr>
					         <tr>
					            <td ><font size="-1"><b>I HAVE VERIFIED DONOR ID: </b><input type=text  style="border:none" ID="txt2_donorID" size=10 value="" name="" ></td>
					            <td><font size="-1"><b>I HAVE VERIFIED DONOR ABO BLOOD TYPE: </b><input style="border:none" ID="txt2_donorABO" type=text  NAME="" size=5 ></td>
					        </tr>
					        <tr><td colspan="2"><font size="-1">I HAVE VERIFIED THAT THE DONOR AND RECIPIENT BLOOD TYPES ARE: <font size="-2"><input type=checkbox ID="ckd2_compatible" >Compatible <font size="-2"><input type=checkbox ID="ckd2_incompatible">Intended Incompatible</td>
					         
					        </tr>
					        <tr><td colspan="2"><font size="-1">I HAVE VERIFIED ORGAN & LATERALITY <i>(if applicable)</i>:
					                <table>
					                <tr><td><font size="-2"><input type=checkbox >Right Kidney<br><input type=checkbox >Left Kidney<br><input type=checkbox >Enbloc Kidneys</td>
					                    <td><font size="-2"><input type=checkbox >Right Partial Liver<br><input type=checkbox >Left Partial Liver<br><input type=checkbox >Whole Liver</td>
					                    <td><font size="-2"><input type=checkbox >Right Lung<br><input type=checkbox >Left Lung<br><input type=checkbox >Bilateral Lung</td>
					                    <td><font size="-2"><input type=checkbox >Heart<br><input type=checkbox >Pancreas<br><input type=checkbox >Small Bowel</td>
					                    <td><font size="-2"><input type=checkbox >VCA<br><input type=checkbox >Vessels<br><br></td>
					                </tr>
					                
					                </table>
					             </td>
					          </tr>
					           <tr><td colspan="2"><font size="-1">I HAVE VERIFIED THAT THIS ORGAN IS INTENDED FOR THIS RECIPIENT:
					           <table><tr><td width="50%"><font size="-2"><input type=checkbox ><b>Packaged Organ<br><i>(Compared OPTN/UNOS Donor ID on organ packaging with the match run)</i></td>
					                      <td><font size="-2"><input type=checkbox ><b>Unpackaged Organ<br><i>(Compared organ's OPTN/UNOS Donor ID with TIEDI generated Donor ID)</i></td>  
					           </tr>
					           </table>
					           
					           </td>
					         
					        </tr>
					       </table>
					    </td>
					</tr>
					
					<tr><td>
					     <table border="1" cellpadding="0" cellspacing="0" width="100%" style="border-collapse:collapse;">
					   <tr>
					        <td colspan="2"><i><font size="-2">(Check one)</font></i><b> I am documenting the implanting translant surgeon <input type=checkbox >visually verified or <input type=checkbox >real-time verified the organ and other vital data on arrival.</b></td>
					   </tr>
					   <tr><td width="70%" >Circulating RN <b>Signature:</td>
					            <td rowspan="2">Date and Time of Verification:<br><br><br></td>
					         </tr>
					         <tr><td>Circulating RN <b>Printed Name: <input style="border:none" type=text  NAME="" size=30 ></td>
					           
					         </tr>
					       </table>
					 </td></tr>
					 <tr><td>    
					     <table border="1" cellpadding="0" cellspacing="0" width="100%" style="border-collapse:collapse;">   
					         <tr bgcolor="#dbdbdb"><td colspan="2"><input type=checkbox ><b>I completed the verification in real time </b> <i> OR </i> <input type=checkbox ><b>I completed the visual verification documented above</b></td>
					         </tr>   
					        <tr  bgcolor="#dbdbdb"><td width="70%">Surgeon <b>Signature:</td>
					            <td rowspan="2">Date and Time: <br><br><br></td>
					         </tr>
					         <tr bgcolor="#dbdbdb"><td>Surgeon <b>Printed Name: <input style="border:none" type=text  NAME="" size=30 ID="txt2_surgeon" ></td>
					           
					         </tr>   
					     </table>          
					</td></tr>    
					</table>
					
					<center>
					<font face="calibri" size=-1><b>ORGAN IMPLANTATION</b></font>
					</center>
					<table border=2 cellpadding="0" cellspacing="0" width="100%">
					<tr><td height="25"><b>Time __<input style="border:none" type=text  NAME="" size=10 > and Date __<input style="border:none" type=text  NAME="" size=10 >of first anastomosis (out of ice time)</b></td></tr>
					<tr>
					</table>
					</form>
					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
								<tr>
								<td ><hr>
								<Table border=0 cellpadding="0" cellspacing="0" width="100%">
								<tr>
								<td width="40%" >PT. NO. <font size=+1>U<%=objRS("HospitalNum")%></font>
								<br><br>
								<br>NAME <font size=+1><%=objRS("Lastname")&", "&objRS("Firstname")&" "&objRS("Middlename")%></font>
								<br>
								<br>DOB <font size=+1><%=objRS("DOB")%></font>
								</td>
								<td width="2%">|<br>|<br>|<br>|<br>|<br>|<br>|<br>|<br>|</td>
								<td width="58%"><font size=-1><b>UW Medicine</b></font>
								<br><font size=-2>Harborview Medical Center - Northwest Hospital & Medical Center
								<br>Valley Medical Center - UW Medical Center
								<br>University of Washington Physicians Seattle, Washington</font>
								<br><b>VERIFICATION OF DONOR ORGAN AND RECIPIENT ABO </b>
								<br><b>AND OTHER VITAL DATA    &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;PAGE 1 OF 1</b>
								<br>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<font size=+1>*UH2060*</font>
								<br><font size=-2>UH2060 REV SEPT 16</td>
								</tr>
								</table>
								</td>

								</tr>
								</table>
                    
				<%	'Close and dereference database objects
                    UserRS.Close
					Set UserRS=Nothing
					UserRS1.Close
					Set UserRS1=Nothing
					
					

					objRS.Close
					Set objRS = Nothing
					Set objParm = Nothing
					Set objCmd3 = Nothing
				
					
		
					oConn.Close
					Set oConn = Nothing
			%>
					
	</body>

</html>

