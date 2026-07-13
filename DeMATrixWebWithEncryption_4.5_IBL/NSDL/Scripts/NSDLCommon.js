"use strict";

function LoadMASTERSJSON(Mode, callback) {
    $.ajax({
        url: "../Handlers/HandlerLoadMasters.ashx",
        async: false,
        data: {
            mode: Mode
        },
        method: "POST",
        success: function (response) {
            if (response.success) {
                if (typeof (callback) === "function")
                    callback(response.data);
            } else {
                AlertBoxModal(response.message, "Validation");
                return false;
            }
        },
        error: function (jqXHR, textStatus, errorThrown) {
            console.log(textStatus, errorThrown);
        }
    });
}

function GenerateHelpList(HelpListName, callback) {

    if ($("#divHelpList").length === 0)
        $("<div id=\"divHelpList\">").appendTo("body");
    var dialog = $("#divHelpList");
    dialog.html("");
    var SelectedRow = null;
    dialog.dialog({
        autoOpen: false,
        height: '610',
        width: "650px",
        modal: true,
        close: function (event, ui) {
            $("#divHelpListFilter").find('input:text').val("");
        },
        buttons: {
            Ok: function () {
                if (SelectedRow && typeof (callback) === "function") {
                    callback(SelectedRow);
                }
                $("#divHelpListFilter").find('input:text').val("");
                $(this).dialog("close");
                return false;
            },
            Cancel: function () {
                $("#divHelpListFilter").find('input:text').val("");
                $(this).dialog("close");
                return false;
            }
        },
    });
    dialog.load("../HTMLS/helplist.html", function () {
        InitialiseHelpListGrid(HelpListName);
        dialog.dialog('option', 'title', HelpListCaption[HelpListName]);
        SelectedRow = null;
        $('#tblHelpListGeneric').jqGrid('setGridParam', {
            onSelectRow: function (id) {
                SelectedRow = $("#tblHelpListGeneric").getRowData(id);
            }, ondblClickRow: function (id) {
                SelectedRow = $("#tblHelpListGeneric").getRowData(id);
                if (SelectedRow && typeof (callback) === "function") {
                    callback(SelectedRow);
                }
                dialog.dialog("close");
                return false;
            }
        });
        dialog.dialog("open");
    });
    return false;
}

function InitialiseHelpListGrid(HelpListName) {
    $("#tblHelpListGeneric").jqGrid({
        datatype: "local",
        mtype: "POST",
        pager: '#tblHelpListGenericPager',
        rowNum: 15,
        autoencode: true,
        jsonReader: {
            root: "data",
            page: "page",
            total: "TotalRecs",
            records: "records",
            repeatitems: false,
            userdata: 'data',
            id: "0"
        },
        postData: {
            postdata: function () {
                return HelpListRequest(HelpListName);
            }
        },
        url: "../Handlers/HandlerHelpList.ashx",
        colModel: ColModel[HelpListName],
        //caption: HelpListCaption[HelpListName],
        altRows: true,
        autowidth: false,
        height: 'auto',
        viewrecords: true,
        ignoreCase: true,
        gridview: true,
        pgbuttons: true,
        pginput: true,
        footerrow: false,
        loadonce: false,
        onPaging: function () {
            $("#tblHelpListGeneric").jqGrid("setGridParam", { "datatype": "json" });
        },
        loadComplete: function (resposne) {
            if (resposne.success === false) {
                AlertBoxModal(resposne.message);
                //setTimeout(function () {
                //    if (resposne.message === "Your Session Expired. Login Again.!") {
                //        alert("You will be redirected away from this screen");
                //        window.location.href = '../../core/ASPX/login.aspx';
                //    }
                //}, 3000);
            }
        }
    });
}

/*ISIN Helplist Start*/

function GenerateISINHelpList(HelpListName, callback) {

    if ($("#divHelpList").length === 0)
        $("<div id=\"divHelpList\">").appendTo("body");
    var dialog = $("#divHelpList");
    dialog.html("");
    var SelectedRow = null;
    dialog.dialog({
        autoOpen: false,
        height: '610',
        width: "650px",
        modal: true,
        close: function (event, ui) {
            $("#divHelpListFilter").find('input:text').val("");
        },
        buttons: {
            Ok: function () {
                if (SelectedRow && typeof (callback) === "function") {
                    callback(SelectedRow);
                }
                $("#divHelpListFilter").find('input:text').val("");
                $(this).dialog("close");
                return false;
            },
            Cancel: function () {
                $("#divHelpListFilter").find('input:text').val("");
                $(this).dialog("close");
                return false;
            }
        },
    });
    dialog.load("../HTMLS/ISINHelpList.html", function () {
        InitialiseISINHelpListGrid(HelpListName);
        dialog.dialog('option', 'title', HelpListCaption[HelpListName]);
        SelectedRow = null;
        $('#tblHelpListGeneric').jqGrid('setGridParam', {
            onSelectRow: function (id) {
                SelectedRow = $("#tblHelpListGeneric").getRowData(id);
            }, ondblClickRow: function (id) {
                SelectedRow = $("#tblHelpListGeneric").getRowData(id);
                if (SelectedRow && typeof (callback) === "function") {
                    callback(SelectedRow);
                }
                dialog.dialog("close");
                return false;
            }
        });
        dialog.dialog("open");
    });
    return false;
}

function InitialiseISINHelpListGrid(HelpListName) {
    $("#tblHelpListGeneric").jqGrid({
        datatype: "local",
        mtype: "POST",
        pager: '#tblHelpListGenericPager',
        rowNum: 15,
        autoencode: true,
        jsonReader: {
            root: "data",
            page: "page",
            total: "TotalRecs",
            records: "records",
            repeatitems: false,
            userdata: 'data',
            id: "0"
        },
        postData: {
            postdata: function () {
                return HelpListRequest(HelpListName);
            }
        },
        url: "../Handlers/HandlerHelpList.ashx",
        colModel: ColModel[HelpListName],
        //caption: HelpListCaption[HelpListName],
        altRows: true,
        autowidth: false,
        height: 'auto',
        viewrecords: true,
        ignoreCase: true,
        gridview: true,
        pgbuttons: true,
        pginput: true,
        footerrow: false,
        loadonce: false,
        onPaging: function () {
            $("#tblHelpListGeneric").jqGrid("setGridParam", { "datatype": "json" });
        },
        loadComplete: function (resposne) {
            if (resposne.success === false) {
                AlertBoxModal(resposne.message);
                //setTimeout(function () {
                //    if (resposne.message === "Your Session Expired. Login Again.!") {
                //        alert("You will be redirected away from this screen");
                //        window.location.href = '../../core/ASPX/login.aspx';
                //    }
                //}, 3000);
            }
        }
    });
}

/*ISIN Helplist End*/

/*DP Helplist Start*/

function GenerateDPHelpList(HelpListName, callback) {

    if ($("#divHelpList").length === 0)
        $("<div id=\"divHelpList\">").appendTo("body");
    var dialog = $("#divHelpList");
    dialog.html("");
    var SelectedRow = null;
    dialog.dialog({
        autoOpen: false,
        height: '610',
        width: "650px",
        modal: true,
        close: function (event, ui) {
            $("#divHelpListFilter").find('input:text').val("");
        },
        buttons: {
            Ok: function () {
                if (SelectedRow && typeof (callback) === "function") {
                    callback(SelectedRow);
                }
                $("#divHelpListFilter").find('input:text').val("");
                $(this).dialog("close");
                return false;
            },
            Cancel: function () {
                $("#divHelpListFilter").find('input:text').val("");
                $(this).dialog("close");
                return false;
            }
        },
    });
    dialog.load("../HTMLS/DPHelplist.html", function () {
        InitialiseDPHelpListGrid(HelpListName);
        dialog.dialog('option', 'title', HelpListCaption[HelpListName]);
        SelectedRow = null;
        $('#tblHelpListGeneric').jqGrid('setGridParam', {
            onSelectRow: function (id) {
                SelectedRow = $("#tblHelpListGeneric").getRowData(id);
            }, ondblClickRow: function (id) {
                SelectedRow = $("#tblHelpListGeneric").getRowData(id);
                if (SelectedRow && typeof (callback) === "function") {
                    callback(SelectedRow);
                }
                dialog.dialog("close");
                return false;
            }
        });
        dialog.dialog("open");
    });
    return false;
}

function InitialiseDPHelpListGrid(HelpListName) {
    $("#tblHelpListGeneric").jqGrid({
        datatype: "local",
        mtype: "POST",
        pager: '#tblHelpListGenericPager',
        rowNum: 15,
        autoencode: true,
        jsonReader: {
            root: "data",
            page: "page",
            total: "TotalRecs",
            records: "records",
            repeatitems: false,
            userdata: 'data',
            id: "0"
        },
        postData: {
            postdata: function () {
                return HelpListRequest(HelpListName);
            }
        },
        url: "../Handlers/HandlerHelpList.ashx",
        colModel: ColModel[HelpListName],
        //caption: HelpListCaption[HelpListName],
        altRows: true,
        autowidth: false,
        height: 'auto',
        viewrecords: true,
        ignoreCase: true,
        gridview: true,
        pgbuttons: true,
        pginput: true,
        footerrow: false,
        loadonce: false,
        onPaging: function () {
            $("#tblHelpListGeneric").jqGrid("setGridParam", { "datatype": "json" });
        },
        loadComplete: function (resposne) {
            if (resposne.success === false) {
                AlertBoxModal(resposne.message);
                //setTimeout(function () {
                //    if (resposne.message === "Your Session Expired. Login Again.!") {
                //        alert("You will be redirected away from this screen");
                //        window.location.href = '../../core/ASPX/login.aspx';
                //    }
                //}, 3000);
            }
        }
    });
}

/*DP Helplist End*/

/*Client Helplist Start*/

function GenerateClientHelpList(HelpListName, callback) {

    if ($("#divHelpList").length === 0)
        $("<div id=\"divHelpList\">").appendTo("body");
    var dialog = $("#divHelpList");
    dialog.html("");
    var SelectedRow = null;
    dialog.dialog({
        autoOpen: false,
        height: '610',
        width: "650px",
        modal: true,
        close: function (event, ui) {
            $("#divHelpListFilter").find('input:text').val("");
        },
        buttons: {
            Ok: function () {
                if (SelectedRow && typeof (callback) === "function") {
                    callback(SelectedRow);
                }
                $("#divHelpListFilter").find('input:text').val("");
                $(this).dialog("close");
                return false;
            },
            Cancel: function () {
                $("#divHelpListFilter").find('input:text').val("");
                $(this).dialog("close");
                return false;
            }
        },
    });
    dialog.load("../HTMLS/ClientHelplist.html", function () {
        InitialiseClientHelpListGrid(HelpListName);
        dialog.dialog('option', 'title', HelpListCaption[HelpListName]);
        SelectedRow = null;
        $('#tblHelpListGeneric').jqGrid('setGridParam', {
            onSelectRow: function (id) {
                SelectedRow = $("#tblHelpListGeneric").getRowData(id);
            }, ondblClickRow: function (id) {
                SelectedRow = $("#tblHelpListGeneric").getRowData(id);
                if (SelectedRow && typeof (callback) === "function") {
                    callback(SelectedRow);
                }
                dialog.dialog("close");
                return false;
            }
        });
        dialog.dialog("open");
    });
    return false;
}

function InitialiseClientHelpListGrid(HelpListName) {
    $("#tblHelpListGeneric").jqGrid({
        datatype: "local",
        mtype: "POST",
        pager: '#tblHelpListGenericPager',
        rowNum: 15,
        autoencode: true,
        jsonReader: {
            root: "data",
            page: "page",
            total: "TotalRecs",
            records: "records",
            repeatitems: false,
            userdata: 'data',
            id: "0"
        },
        postData: {
            postdata: function () {
                return HelpListRequest(HelpListName);
            }
        },
        url: "../Handlers/HandlerHelpList.ashx",
        colModel: ColModel[HelpListName],
        //caption: HelpListCaption[HelpListName],
        altRows: true,
        autowidth: false,
        height: 'auto',
        viewrecords: true,
        ignoreCase: true,
        gridview: true,
        pgbuttons: true,
        pginput: true,
        footerrow: false,
        loadonce: false,
        onPaging: function () {
            $("#tblHelpListGeneric").jqGrid("setGridParam", { "datatype": "json" });
        },
        loadComplete: function (resposne) {
            if (resposne.success === false) {
                AlertBoxModal(resposne.message);
                //setTimeout(function () {
                //    if (resposne.message === "Your Session Expired. Login Again.!") {
                //        alert("You will be redirected away from this screen");
                //        window.location.href = '../../core/ASPX/login.aspx';
                //    }
                //}, 3000);
            }
        }
    });
}

/*Client Helplist End*/

/*CMBP Helplist Start*/

function GenerateCMBPHelpList(HelpListName, callback) {

    if ($("#divHelpList").length === 0)
        $("<div id=\"divHelpList\">").appendTo("body");
    var dialog = $("#divHelpList");
    dialog.html("");
    var SelectedRow = null;
    dialog.dialog({
        autoOpen: false,
        height: '610',
        width: "650px",
        modal: true,
        close: function (event, ui) {
            $("#divHelpListFilter").find('input:text').val("");
        },
        buttons: {
            Ok: function () {
                if (SelectedRow && typeof (callback) === "function") {
                    callback(SelectedRow);
                }
                $("#divHelpListFilter").find('input:text').val("");
                $(this).dialog("close");
                return false;
            },
            Cancel: function () {
                $("#divHelpListFilter").find('input:text').val("");
                $(this).dialog("close");
                return false;
            }
        },
    });
    dialog.load("../HTMLS/CMBPHelplist.html", function () {
        InitialiseCMBPHelpListGrid(HelpListName);
        dialog.dialog('option', 'title', HelpListCaption[HelpListName]);
        SelectedRow = null;
        $('#tblHelpListGeneric').jqGrid('setGridParam', {
            onSelectRow: function (id) {
                SelectedRow = $("#tblHelpListGeneric").getRowData(id);
            }, ondblClickRow: function (id) {
                SelectedRow = $("#tblHelpListGeneric").getRowData(id);
                if (SelectedRow && typeof (callback) === "function") {
                    callback(SelectedRow);
                }
                dialog.dialog("close");
                return false;
            }
        });
        dialog.dialog("open");
    });
    return false;
}

function InitialiseCMBPHelpListGrid(HelpListName) {
    $("#tblHelpListGeneric").jqGrid({
        datatype: "local",
        mtype: "POST",
        pager: '#tblHelpListGenericPager',
        rowNum: 15,
        autoencode: true,
        jsonReader: {
            root: "data",
            page: "page",
            total: "TotalRecs",
            records: "records",
            repeatitems: false,
            userdata: 'data',
            id: "0"
        },
        postData: {
            postdata: function () {
                return HelpListRequest(HelpListName);
            }
        },
        url: "../Handlers/HandlerHelpList.ashx",
        colModel: ColModel[HelpListName],
        //caption: HelpListCaption[HelpListName],
        altRows: true,
        autowidth: false,
        height: 'auto',
        viewrecords: true,
        ignoreCase: true,
        gridview: true,
        pgbuttons: true,
        pginput: true,
        footerrow: false,
        loadonce: false,
        onPaging: function () {
            $("#tblHelpListGeneric").jqGrid("setGridParam", { "datatype": "json" });
        },
        loadComplete: function (resposne) {
            if (resposne.success === false) {
                AlertBoxModal(resposne.message);
                //setTimeout(function () {
                //    if (resposne.message === "Your Session Expired. Login Again.!") {
                //        alert("You will be redirected away from this screen");
                //        window.location.href = '../../core/ASPX/login.aspx';
                //    }
                //}, 3000);
            }
        }
    });
}

/*CMBP Helplist End*/

/*Reason Purpose Helplist*/

function GenerateReasonPurposeHelpList(HelpListName, callback) {

    if ($("#divHelpList").length === 0)
        $("<div id=\"divHelpList\">").appendTo("body");
    var dialog = $("#divHelpList");
    dialog.html("");
    var SelectedRow = null;
    dialog.dialog({
        autoOpen: false,
        height: '610',
        width: "650px",
        modal: true,
        close: function (event, ui) {
            $("#divHelpListFilter").find('input:text').val("");
        },
        buttons: {
            Ok: function () {
                if (SelectedRow && typeof (callback) === "function") {
                    callback(SelectedRow);
                }
                $("#divHelpListFilter").find('input:text').val("");
                $(this).dialog("close");
                return false;
            },
            Cancel: function () {
                $("#divHelpListFilter").find('input:text').val("");
                $(this).dialog("close");
                return false;
            }
        },
    });
    dialog.load("../HTMLS/ReasonPurposeHelplist.html", function () {
        InitialiseReasonPurposeHelpListGrid(HelpListName);
        dialog.dialog('option', 'title', HelpListCaption[HelpListName]);
        SelectedRow = null;
        $('#tblHelpListGeneric').jqGrid('setGridParam', {
            onSelectRow: function (id) {
                SelectedRow = $("#tblHelpListGeneric").getRowData(id);
            }, ondblClickRow: function (id) {
                SelectedRow = $("#tblHelpListGeneric").getRowData(id);
                if (SelectedRow && typeof (callback) === "function") {
                    callback(SelectedRow);
                }
                dialog.dialog("close");
                return false;
            }
        });
        dialog.dialog("open");
    });
    return false;
}

function InitialiseReasonPurposeHelpListGrid(HelpListName) {
    $("#tblHelpListGeneric").jqGrid({
        datatype: "local",
        mtype: "POST",
        pager: '#tblHelpListGenericPager',
        rowNum: 15,
        autoencode: true,
        jsonReader: {
            root: "data",
            page: "page",
            total: "TotalRecs",
            records: "records",
            repeatitems: false,
            userdata: 'data',
            id: "0"
        },
        postData: {
            postdata: function () {
                return HelpListRequest(HelpListName);
            }
        },
        url: "../Handlers/HandlerHelpList.ashx",
        colModel: ColModel[HelpListName],
        //caption: HelpListCaption[HelpListName],
        altRows: true,
        autowidth: false,
        height: 'auto',
        viewrecords: true,
        ignoreCase: true,
        gridview: true,
        pgbuttons: true,
        pginput: true,
        footerrow: false,
        loadonce: false,
        onPaging: function () {
            $("#tblHelpListGeneric").jqGrid("setGridParam", { "datatype": "json" });
        },
        loadComplete: function (resposne) {
            if (resposne.success === false) {
                AlertBoxModal(resposne.message);
                //setTimeout(function () {
                //    if (resposne.message === "Your Session Expired. Login Again.!") {
                //        alert("You will be redirected away from this screen");
                //        window.location.href = '../../core/ASPX/login.aspx';
                //    }
                //}, 3000);
            }
        }
    });
}

/*Reason Purpose Helplist*/

function HelpListTabRequest(HelpList, self) {
    var callreq = {
        code: self,
        mode: HelpList,
        name: "",
        pageno: 1,
        pagesize: 20
    }
    return JSON.stringify(callreq);
}

function HelpListClientTabRequest(HelpList, self, slip, no) {
    var callreq = {
        code: self,
        mode: HelpList,
        name: "",
        pageno: 1,
        pagesize: 20,
        slip: slip,
        series: no
    }
    return JSON.stringify(callreq);
}

function LoadJsonHelpList(Postdata, callback) {    
    $.ajax({
        url: "../Handlers/HandlerHelpList.ashx",
        async: false,
        data: { postdata: Postdata },
        method: "POST",
        success: function (response) {
            if (response.success === true) {
                callback(response.data);
            }
            if (!response.success) {
                AlertBoxModal("Failure", "", null, response.message);
            }
        },
        error: function (jqXHR, textStatus, errorThrown) {
            console.log(textStatus, errorThrown);
        }
    });
}

function CallHelpListOnTab(HelpList, callback, self) {
    LoadJsonHelpList(HelpListTabRequest(HelpList, self), function (data) {
        if (data.length > 0) {
            callback(data[0]);
        } else {
            // $(".HelpList" + HelpList).find('input:text').val("");
            alert("Invalid " + HelpList);
        }
    });
}

function CallClientHelpListOnTab(HelpList, callback, self, slip, no) {
    LoadJsonHelpList(HelpListClientTabRequest(HelpList, self, slip, no), function (data) {
        if (data.length > 0) {
            callback(data[0]);
        } else {
            // $(".HelpList" + HelpList).find('input:text').val("");
            alert("Invalid " + HelpList);
        }
    });
}

function LoadJsonSettlementHelpList(Postdata, callback) {
    $.ajax({
        url: "../Handlers/HandlerLoadMasters.ashx",
        async: false,
        data: { postdata: Postdata },
        method: "POST",
        success: function (response) {
            if (response.success === true) {
                callback(response.data);
            }
            if (!response.success) {
                AlertBoxModal("Failure", "", null, response.message);
            }
        },
        error: function (jqXHR, textStatus, errorThrown) {
            console.log(textStatus, errorThrown);
        }
    });
}

function CallSettlementHelpListOnTab(HelpList, callback, self) {
    LoadJsonHelpList(HelpListTabRequest(HelpList, self), function (data) {
        if (data.length > 0) {
            callback(data[0]);
        } else {
            // $(".HelpList" + HelpList).find('input:text').val("");
            alert("Invalid " + HelpList);
        }
    });
}

/* Added For For Display Pledge No Start */

function GeneratePledgeClosureConfirmationHelpList(HelpListName, callback) {
    if ($("#divHelpList").length === 0)
        $("<div id=\"divHelpList\">").appendTo("body");
    var dialog = $("#divHelpList");
    dialog.html("");
    var SelectedRow = null;
    dialog.dialog({
        autoOpen: false,
        height: '610',
        width: "650px",
        modal: true,
        close: function (event, ui) {
            $("#divHelpListFilter").find('input:text').val("");
        },
        buttons: {
            Ok: function () {
                if (SelectedRow && typeof (callback) === "function") {
                    callback(SelectedRow);
                }
                $("#divHelpListFilter").find('input:text').val("");
                $(this).dialog("close");
                return false;
            },
            Cancel: function () {
                $("#divHelpListFilter").find('input:text').val("");
                $(this).dialog("close");
                return false;
            }
        },
    });
    dialog.load("../HTMLS/PledgeClosureConfirmationHelpList.html", function () {
        InitialisePledgeClosureConfirmationHelpListGrid(HelpListName);
        dialog.dialog('option', 'title', HelpListCaption[HelpListName]);
        SelectedRow = null;
        $('#tblHelpListGeneric').jqGrid('setGridParam', {
            onSelectRow: function (id) {
                SelectedRow = $("#tblHelpListGeneric").getRowData(id);
            }, ondblClickRow: function (id) {
                SelectedRow = $("#tblHelpListGeneric").getRowData(id);
                if (SelectedRow && typeof (callback) === "function") {
                    callback(SelectedRow);
                }
                dialog.dialog("close");
                return false;
            }
        });
        dialog.dialog("open");
    });
    return false;
}

function InitialisePledgeClosureConfirmationHelpListGrid(HelpListName) {
    $("#tblHelpListGeneric").jqGrid({
        datatype: "local",
        mtype: "POST",
        pager: '#tblHelpListGenericPager',
        rowNum: 5,
        autoencode: true,
        jsonReader: {
            root: "data",
            page: "page",
            total: "TotalRecs",
            records: "records",
            repeatitems: false,
            userdata: 'data',
            id: "0"
        },
        postData: {
            postdata: function () {
                return HelpListRequest(HelpListName);
            }
        },
        url: "../Handlers/HandlerHelpList.ashx",
        colModel: ColModel[HelpListName],
        //caption: HelpListCaption[HelpListName],
        altRows: true,
        autowidth: false,
        height: 'auto',
        viewrecords: true,
        ignoreCase: true,
        gridview: true,
        pgbuttons: true,
        pginput: true,
        footerrow: false,
        loadonce: false,
        onPaging: function () {
            $("#tblHelpListGeneric").jqGrid("setGridParam", { "datatype": "json" });
        },
        loadComplete: function (resposne) {
            if (resposne.success === false) {
                AlertBoxModal(resposne.message);
                //setTimeout(function () {
                //    if (resposne.message === "Your Session Expired. Login Again.!") {
                //        alert("You will be redirected away from this screen");
                //        window.location.href = '../../core/ASPX/login.aspx';
                //    }
                //}, 3000);
            }
        }
    });
}

function GeneratePledgeInvoationConfirmationHelpList(HelpListName, callback) {
    if ($("#divHelpList").length === 0)
        $("<div id=\"divHelpList\">").appendTo("body");
    var dialog = $("#divHelpList");
    dialog.html("");
    var SelectedRow = null;
    dialog.dialog({
        autoOpen: false,
        height: '610',
        width: "650px",
        modal: true,
        close: function (event, ui) {
            $("#divHelpListFilter").find('input:text').val("");
        },
        buttons: {
            Ok: function () {
                if (SelectedRow && typeof (callback) === "function") {
                    callback(SelectedRow);
                }
                $("#divHelpListFilter").find('input:text').val("");
                $(this).dialog("close");
                return false;
            },
            Cancel: function () {
                $("#divHelpListFilter").find('input:text').val("");
                $(this).dialog("close");
                return false;
            }
        },
    });
    dialog.load("../HTMLS/PledgeInvocationConfirmationHelpList.html", function () {
        InitialisePledgeInvocationConfirmationHelpListGrid(HelpListName);
        dialog.dialog('option', 'title', HelpListCaption[HelpListName]);
        SelectedRow = null;
        $('#tblHelpListGeneric').jqGrid('setGridParam', {
            onSelectRow: function (id) {
                SelectedRow = $("#tblHelpListGeneric").getRowData(id);
            }, ondblClickRow: function (id) {
                SelectedRow = $("#tblHelpListGeneric").getRowData(id);
                if (SelectedRow && typeof (callback) === "function") {
                    callback(SelectedRow);
                }
                dialog.dialog("close");
                return false;
            }
        });
        dialog.dialog("open");
    });
    return false;
}

function InitialisePledgeInvocationConfirmationHelpListGrid(HelpListName) {
    $("#tblHelpListGeneric").jqGrid({
        datatype: "local",
        mtype: "POST",
        pager: '#tblHelpListGenericPager',
        rowNum: 5,
        autoencode: true,
        jsonReader: {
            root: "data",
            page: "page",
            total: "TotalRecs",
            records: "records",
            repeatitems: false,
            userdata: 'data',
            id: "0"
        },
        postData: {
            postdata: function () {
                return HelpListRequest(HelpListName);
            }
        },
        url: "../Handlers/HandlerHelpList.ashx",
        colModel: ColModel[HelpListName],
        //caption: HelpListCaption[HelpListName],
        altRows: true,
        autowidth: false,
        height: 'auto',
        viewrecords: true,
        ignoreCase: true,
        gridview: true,
        pgbuttons: true,
        pginput: true,
        footerrow: false,
        loadonce: false,
        onPaging: function () {
            $("#tblHelpListGeneric").jqGrid("setGridParam", { "datatype": "json" });
        },
        loadComplete: function (resposne) {
            if (resposne.success === false) {
                AlertBoxModal(resposne.message);
                //setTimeout(function () {
                //    if (resposne.message === "Your Session Expired. Login Again.!") {
                //        alert("You will be redirected away from this screen");
                //        window.location.href = '../../core/ASPX/login.aspx';
                //    }
                //}, 3000);
            }
        }
    });
}

function GeneratePledgeClosureHelpList(HelpListName, callback) {
    if ($("#divHelpList").length === 0)
        $("<div id=\"divHelpList\">").appendTo("body");
    var dialog = $("#divHelpList");
    dialog.html("");
    var SelectedRow = null;
    dialog.dialog({
        autoOpen: false,
        height: '610',
        width: "650px",
        modal: true,
        close: function (event, ui) {
            $("#divHelpListFilter").find('input:text').val("");
        },
        buttons: {
            Ok: function () {
                if (SelectedRow && typeof (callback) === "function") {
                    callback(SelectedRow);
                }
                $("#divHelpListFilter").find('input:text').val("");
                $(this).dialog("close");
                return false;
            },
            Cancel: function () {
                $("#divHelpListFilter").find('input:text').val("");
                $(this).dialog("close");
                return false;
            }
        },
    });
    dialog.load("../HTMLS/PledgeClosureHelpList.html", function () {
        InitialisePledgeClosureHelpListGrid(HelpListName);
        dialog.dialog('option', 'title', HelpListCaption[HelpListName]);
        SelectedRow = null;
        $('#tblHelpListGeneric').jqGrid('setGridParam', {
            onSelectRow: function (id) {
                SelectedRow = $("#tblHelpListGeneric").getRowData(id);
            }, ondblClickRow: function (id) {
                SelectedRow = $("#tblHelpListGeneric").getRowData(id);
                if (SelectedRow && typeof (callback) === "function") {
                    callback(SelectedRow);
                }
                dialog.dialog("close");
                return false;
            }
        });
        dialog.dialog("open");
    });
    return false;
}

function InitialisePledgeClosureHelpListGrid(HelpListName) {
    $("#tblHelpListGeneric").jqGrid({
        datatype: "local",
        mtype: "POST",
        pager: '#tblHelpListGenericPager',
        rowNum: 5,
        autoencode: true,
        jsonReader: {
            root: "data",
            page: "page",
            total: "TotalRecs",
            records: "records",
            repeatitems: false,
            userdata: 'data',
            id: "0"
        },
        postData: {
            postdata: function () {
                return HelpListRequest(HelpListName);
            }
        },
        url: "../Handlers/HandlerHelpList.ashx",
        colModel: ColModel[HelpListName],
        //caption: HelpListCaption[HelpListName],
        altRows: true,
        autowidth: false,
        height: 'auto',
        viewrecords: true,
        ignoreCase: true,
        gridview: true,
        pgbuttons: true,
        pginput: true,
        footerrow: false,
        loadonce: false,
        onPaging: function () {
            $("#tblHelpListGeneric").jqGrid("setGridParam", { "datatype": "json" });
        },
        loadComplete: function (resposne) {
            if (resposne.success === false) {
                AlertBoxModal(resposne.message);
                //setTimeout(function () {
                //    if (resposne.message === "Your Session Expired. Login Again.!") {
                //        alert("You will be redirected away from this screen");
                //        window.location.href = '../../core/ASPX/login.aspx';
                //    }
                //}, 3000);
            }
        }
    });
}

function GeneratePledgeInvocationHelpList(HelpListName, callback) {
    if ($("#divHelpList").length === 0)
        $("<div id=\"divHelpList\">").appendTo("body");
    var dialog = $("#divHelpList");
    dialog.html("");
    var SelectedRow = null;
    dialog.dialog({
        autoOpen: false,
        height: '610',
        width: "650px",
        modal: true,
        close: function (event, ui) {
            $("#divHelpListFilter").find('input:text').val("");
        },
        buttons: {
            Ok: function () {
                if (SelectedRow && typeof (callback) === "function") {
                    callback(SelectedRow);
                }
                $("#divHelpListFilter").find('input:text').val("");
                $(this).dialog("close");
                return false;
            },
            Cancel: function () {
                $("#divHelpListFilter").find('input:text').val("");
                $(this).dialog("close");
                return false;
            }
        },
    });
    dialog.load("../HTMLS/PledgeInvocationHelpList.html", function () {
        InitialisePledgeInvocationHelpListGrid(HelpListName);
        dialog.dialog('option', 'title', HelpListCaption[HelpListName]);
        SelectedRow = null;
        $('#tblHelpListGeneric').jqGrid('setGridParam', {
            onSelectRow: function (id) {
                SelectedRow = $("#tblHelpListGeneric").getRowData(id);
            }, ondblClickRow: function (id) {
                SelectedRow = $("#tblHelpListGeneric").getRowData(id);
                if (SelectedRow && typeof (callback) === "function") {
                    callback(SelectedRow);
                }
                dialog.dialog("close");
                return false;
            }
        });
        dialog.dialog("open");
    });
    return false;
}

function InitialisePledgeInvocationHelpListGrid(HelpListName) {
    $("#tblHelpListGeneric").jqGrid({
        datatype: "local",
        mtype: "POST",
        pager: '#tblHelpListGenericPager',
        rowNum: 5,
        autoencode: true,
        jsonReader: {
            root: "data",
            page: "page",
            total: "TotalRecs",
            records: "records",
            repeatitems: false,
            userdata: 'data',
            id: "0"
        },
        postData: {
            postdata: function () {
                return HelpListRequest(HelpListName);
            }
        },
        url: "../Handlers/HandlerHelpList.ashx",
        colModel: ColModel[HelpListName],
        //caption: HelpListCaption[HelpListName],
        altRows: true,
        autowidth: false,
        height: 'auto',
        viewrecords: true,
        ignoreCase: true,
        gridview: true,
        pgbuttons: true,
        pginput: true,
        footerrow: false,
        loadonce: false,
        onPaging: function () {
            $("#tblHelpListGeneric").jqGrid("setGridParam", { "datatype": "json" });
        },
        loadComplete: function (resposne) {
            if (resposne.success === false) {
                AlertBoxModal(resposne.message);
                //setTimeout(function () {
                //    if (resposne.message === "Your Session Expired. Login Again.!") {
                //        alert("You will be redirected away from this screen");
                //        window.location.href = '../../core/ASPX/login.aspx';
                //    }
                //}, 3000);
            }
        }
    });
}

function GeneratePledgeConfirmationHelpList(HelpListName, callback) {
    if ($("#divHelpList").length === 0)
        $("<div id=\"divHelpList\">").appendTo("body");
    var dialog = $("#divHelpList");
    dialog.html("");
    var SelectedRow = null;
    dialog.dialog({
        autoOpen: false,
        height: '610',
        width: "650px",
        modal: true,
        close: function (event, ui) {
            $("#divHelpListFilter").find('input:text').val("");
        },
        buttons: {
            Ok: function () {
                if (SelectedRow && typeof (callback) === "function") {
                    callback(SelectedRow);
                }
                $("#divHelpListFilter").find('input:text').val("");
                $(this).dialog("close");
                return false;
            },
            Cancel: function () {
                $("#divHelpListFilter").find('input:text').val("");
                $(this).dialog("close");
                return false;
            }
        },
    });
    dialog.load("../HTMLS/PledgeConfirmationHelplist.html", function () {
        InitialisePledgeConfirmationHelpListGrid(HelpListName);
        dialog.dialog('option', 'title', HelpListCaption[HelpListName]);
        SelectedRow = null;
        $('#tblHelpListGeneric').jqGrid('setGridParam', {
            onSelectRow: function (id) {
                SelectedRow = $("#tblHelpListGeneric").getRowData(id);
            }, ondblClickRow: function (id) {
                SelectedRow = $("#tblHelpListGeneric").getRowData(id);
                if (SelectedRow && typeof (callback) === "function") {
                    callback(SelectedRow);
                }
                dialog.dialog("close");
                return false;
            }
        });
        dialog.dialog("open");
    });
    return false;
}

function InitialisePledgeConfirmationHelpListGrid(HelpListName) {
    $("#tblHelpListGeneric").jqGrid({
        datatype: "local",
        mtype: "POST",
        pager: '#tblHelpListGenericPager',
        rowNum: 5,
        autoencode: true,
        jsonReader: {
            root: "data",
            page: "page",
            total: "TotalRecs",
            records: "records",
            repeatitems: false,
            userdata: 'data',
            id: "0"
        },
        postData: {
            postdata: function () {
                return HelpListRequest(HelpListName);
            }
        },
        url: "../Handlers/HandlerHelpList.ashx",
        colModel: ColModel[HelpListName],
        //caption: HelpListCaption[HelpListName],
        altRows: true,
        autowidth: false,
        height: 'auto',
        viewrecords: true,
        ignoreCase: true,
        gridview: true,
        pgbuttons: true,
        pginput: true,
        footerrow: false,
        loadonce: false,
        onPaging: function () {
            $("#tblHelpListGeneric").jqGrid("setGridParam", { "datatype": "json" });
        },
        loadComplete: function (resposne) {
            if (resposne.success === false) {
                AlertBoxModal(resposne.message);
                //setTimeout(function () {
                //    if (resposne.message === "Your Session Expired. Login Again.!") {
                //        alert("You will be redirected away from this screen");
                //        window.location.href = '../../core/ASPX/login.aspx';
                //    }
                //}, 3000);
            }
        }
    });
}

/* Added For For Display Pledge No End */