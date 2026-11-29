' Generated Code Do Not Modify
' package org.allbinary.business.init
' juses Directory AbPath

Type InitInfo2 Extends JObject
    Field directory_InitInfo2_t:Directory

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_InitInfo2()
        Self.directory_InitInfo2_t = Directory_S.getInstance()
    End Method

    Method jinit_InitInfo2:InitInfo2()
        Self.jfields_InitInfo2()
        Return Self
    End Method
    

    Method isTestHtmlPathValid:Int(value:AbPath)
        Return Self.directory_InitInfo2_t.create(value)
    End Method
    

    Method isMainPathValid:Int(value:AbPath)
        Return Self.directory_InitInfo2_t.create(value)
    End Method
End Type

Type InitInfo2_S
    Global jinst:InitInfo2_S
    Field instance:InitInfo2

    Function jc:InitInfo2_S()
        If jinst = Null Then
            jinst = New InitInfo2_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New InitInfo2.jinit_InitInfo2()
    End Method
    

    Function getInstance:InitInfo2()
        Return InitInfo2_S.jc().instance
    End Function
End Type

