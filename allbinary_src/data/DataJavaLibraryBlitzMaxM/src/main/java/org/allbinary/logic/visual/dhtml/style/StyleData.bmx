' Generated Code Do Not Modify
' package org.allbinary.logic.visual.dhtml.style
' juses

Type StyleData Extends JObject
    Field NAME:String
    Field NAMEMAXLEN:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_StyleData()
        Self.NAME = "STYLE_NAME"
        Self.NAMEMAXLEN = 255
    End Method
    

    Method jinit_StyleData:StyleData()
        Self.jfields_StyleData()
        Return Self
    End Method
End Type

Type StyleData_S
    Global jinst:StyleData_S
    Field instance:StyleData

    Function jc:StyleData_S()
        If jinst = Null Then
            jinst = New StyleData_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New StyleData.jinit_StyleData()
    End Method
    

    Function getInstance:StyleData()
        Return StyleData_S.jc().instance
    End Function
End Type

