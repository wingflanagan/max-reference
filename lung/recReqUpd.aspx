<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="recReqUpd.aspx.cs" Inherits="TxEpic.max.lung.recReqUpd" %>
<!--#INCLUDE VIRTUAL=../validate.js-->
<script language="javascript">
function DropDownChanged(objValue,objField) {
  if (objValue == "Other") {
    document.getElementById(objField).style.display = "block";
    document.getElementById(objField).select();
    document.getElementById(objField).focus();
  }
  else {
    document.getElementById(objField).style.display = "none";
  }
}
</script>