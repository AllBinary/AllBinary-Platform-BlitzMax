' Generated Code Do Not Modify
' package org.allbinary.globals
' juses

Type GLOBALS2 Extends JObject

    Method jinit_GLOBALS2:GLOBALS2()
        Return Self
    End Method
End Type

Type GLOBALS2_S
    Global jinst:GLOBALS2_S
    Field GETCURRENTLOCATION:String
    Field GETCURRENTHOMELOCATION:String
    Field GENERATEALLSTORES:String
    Field LICENSEAGREEMENT:String
    Field CREATEDATABASES:String
    Field VIEWNAME:String
    Field SETSHIPPINGTYPE:String
    Field VIEWSUMMARY:String
    Field SET:String
    Field SELECT_:String
    Field SELECTNEW:String
    Field SELECTEXISTING:String
    Field PROCESS:String
    Field LOGINSUCCESS:String
    Field LOGINFAILED:String
    Field NONE:String
    Field TOP:String
    Field LEFT:String
    Field RIGHT:String
    Field BACK:String
    Field BOTTOM:String
    Field FRONT:String
    Field AUTHORIZE:String
    Field AUTHORIZEANDEVALBODY:String
    Field AUTHORIZEANDEVALBODYONERROR:String
    Field AUTHORIZEORDEREVALBODYONERROR:String
    Field AUTHORIZEFORMEVALBODYONERROR:String
    Field AUTHORIZEORDERANDSKIPBODY:String
    Field AUTHORIZEORDERANDEVALBODY:String
    Field EDITPRICING:String
    Field UPDATEPRICING:String
    Field SETPAYMENTMETHOD:String
    Field BACKUP:String
    Field RESTORE:String
    Field SUMMARY:String
    Field DESCRIPTION:String
    Field IMG:String
    Field HREF:String
    Field KEYWORD:String
    Field TYPE_:String
    Field DATA:String
    Field NUM:String
    Field PRICE:String
    Field REGISTER:String
    Field CHECKOUT:String
    Field ADMINCOMMAND:String
    Field PROCESSBODYIFNOTAUTHENTICATED:String
    Field PROCESSBODYIFAUTHENTICATED:String
    Field PROCESSTRANSACTION:String
    Field NEWPASSWORD:String
    Field CHANGEPASSWORD:String
    Field JDBCDRIVER:String
    Field WEBAPPPATH:String
    Field AMOUNTVALUE:String
    Field GETORDERIDFROMSESSION:String
    Field SETUPPAYMENTMETHODS:String
    Field CANCELSTOREFRONT:String
    Field ADJUST:String
    Field ISASUBSET:String
    Field NOTASUBSET:String
    Field GENERATE:String
    Field VIEW:String
    Field EDIT:String
    Field NEW_:String
    Field SEARCH:String

    Function jc:GLOBALS2_S()
        If jinst = Null Then
            jinst = New GLOBALS2_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.GETCURRENTLOCATION = "Get Current Location"
        Self.GETCURRENTHOMELOCATION = "Get Current Home Location"
        Self.GENERATEALLSTORES = "Generate All Stores"
        Self.LICENSEAGREEMENT = "License Agreement"
        Self.CREATEDATABASES = "Create Databases"
        Self.VIEWNAME = "VIEW_NAME"
        Self.SETSHIPPINGTYPE = "Set Shipping Type"
        Self.VIEWSUMMARY = "View Summary"
        Self.SET = "Set"
        Self.SELECT_ = "Select"
        Self.SELECTNEW = "Select New"
        Self.SELECTEXISTING = "Select Existing"
        Self.PROCESS = "Process"
        Self.LOGINSUCCESS = "Login Successful"
        Self.LOGINFAILED = "Login Failed"
        Self.NONE = "None"
        Self.TOP = "Top"
        Self.LEFT = "Left"
        Self.RIGHT = "Right"
        Self.BACK = "Back"
        Self.BOTTOM = "Bottom"
        Self.FRONT = "Front"
        Self.AUTHORIZE = "Authorize"
        Self.AUTHORIZEANDEVALBODY = "Authorize AND EVAL BODY"
        Self.AUTHORIZEANDEVALBODYONERROR = "Authorize AND EVAL BODY On Error"
        Self.AUTHORIZEORDEREVALBODYONERROR = "Authorize Order Eval On Error"
        Self.AUTHORIZEFORMEVALBODYONERROR = "Authorize Form Eval On Error"
        Self.AUTHORIZEORDERANDSKIPBODY = "Authorize Order Skip"
        Self.AUTHORIZEORDERANDEVALBODY = "Authorize Order Eval"
        Self.EDITPRICING = "Edit Pricing"
        Self.UPDATEPRICING = "Update Pricing"
        Self.SETPAYMENTMETHOD = "Set Payment Method"
        Self.BACKUP = "Backup"
        Self.RESTORE = "Restore"
        Self.SUMMARY = "Summary"
        Self.DESCRIPTION = "Description"
        Self.IMG = "img"
        Self.HREF = "href"
        Self.KEYWORD = "keyword"
        Self.TYPE_ = "TYPE"
        Self.DATA = "DATA"
        Self.NUM = "NUM"
        Self.PRICE = "PRICE"
        Self.REGISTER = "Register"
        Self.CHECKOUT = "Checkout"
        Self.ADMINCOMMAND = "AdminCommand"
        Self.PROCESSBODYIFNOTAUTHENTICATED = "Not Authenticated"
        Self.PROCESSBODYIFAUTHENTICATED = "Authenticated"
        Self.PROCESSTRANSACTION = "Process Transaction"
        Self.NEWPASSWORD = "New Password"
        Self.CHANGEPASSWORD = "Change Password"
        Self.JDBCDRIVER = "Jdbc Driver"
        Self.WEBAPPPATH = "Webapp Path"
        Self.AMOUNTVALUE = "Amount Value"
        Self.GETORDERIDFROMSESSION = "Get Order Id From Session"
        Self.SETUPPAYMENTMETHODS = "Setup Payment Methods"
        Self.CANCELSTOREFRONT = "Cancel Store Front"
        Self.ADJUST = "Adjust"
        Self.ISASUBSET = "Is a Subset"
        Self.NOTASUBSET = "Not a Subset"
        Self.GENERATE = "Generate"
        Self.VIEW = "View"
        Self.EDIT = "Edit"
        Self.NEW_ = "New"
        Self.SEARCH = "Search"
    End Method
End Type

