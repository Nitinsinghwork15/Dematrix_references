function encryptpassword() {


    //////encrypt password///////
    var _result = "";
    var str = document.getElementById("txtPwd").value;
   // var temp = str.ToCharArray();

    var temp = str.split("")
    for (var i = 0; i < temp.length; i++) {
        temp[i] = temp[i].charCodeAt(0);
        temp[i] = temp[i] - temp.length;
        _result += String.fromCharCode(temp[i]);
    }

    var pass = _result + "xDg7t*4g(8OyhyZ";

    //return pass;
    document.getElementById("uyiuusa").value = pass;
    document.getElementById("txtPwd").value = "";
    
    
    ////////encrypt user id///////

    var _result1 = "";
    var str1 = document.getElementById("txtUserId").value;
    // var temp = str.ToCharArray();

    var temp1 = str1.split("")
    for (var i = 0; i < temp1.length; i++) {
        temp1[i] = temp1[i].charCodeAt(0);
        temp1[i] = temp1[i] - temp1.length;
        _result1 += String.fromCharCode(temp1[i]);;
    }

    var pass1 =_result1 + "xDg7t*4g(8OyhyZ";
    //return pass;

    document.getElementById("hkjhglkj").value = pass1;
    document.getElementById("txtUserId").value = "";

}

