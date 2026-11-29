' Generated Code Do Not Modify
' package org.allbinary.logic.visual.dhtml.style.css.property.color.background
' juses

Type BackgroundColorData Extends JObject
    Field VALUE:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_BackgroundColorData()
        Self.VALUE = "background-color"
    End Method
    

    Method jinit_BackgroundColorData:BackgroundColorData()
        Self.jfields_BackgroundColorData()
        Return Self
    End Method
End Type

Type BackgroundColorData_S
    Global jinst:BackgroundColorData_S
    Field instance:BackgroundColorData

    Function jc:BackgroundColorData_S()
        If jinst = Null Then
            jinst = New BackgroundColorData_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New BackgroundColorData.jinit_BackgroundColorData()
    End Method
    

    Function getInstance:BackgroundColorData()
        Return BackgroundColorData_S.jc().instance
    End Function
End Type

